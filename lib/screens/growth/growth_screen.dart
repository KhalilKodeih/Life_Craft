import 'dart:async';

import 'package:flutter/material.dart';

import '../../database/repositories/growth_repository.dart';
import '../../database/repositories/task_repository.dart';
import '../../i18n/strings.g.dart';
import '../../theme/app_theme.dart';
import '../tasks/models/task_model.dart';
import 'models/growth_data.dart';
import 'widgets/growth_editor.dart';
import 'widgets/growth_overview.dart';

class GrowthPage extends StatefulWidget {
  const GrowthPage({super.key});

  @override
  State<GrowthPage> createState() => GrowthPageState();
}

class GrowthPageState extends State<GrowthPage> with WidgetsBindingObserver {
  final _repository = GrowthRepository.instance;
  late Future<GrowthData> _load;
  late Stream<({List<Task> tasks, Set<String> archived})> _taskUpdates;
  DateTime _today = growthToday();
  Timer? _midnight;
  bool _saving = false;
  bool _showAllHabits = false;

  Future<void> openReminderItem(String id, GrowthTargetType? type) async {
    late final GrowthData data;
    try {
      data = await _load;
    } catch (error) {
      debugPrint('Failed to load growth reminder item $id: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(Translations.of(context).growth.loadFailed)),
        );
      }
      return;
    }

    if (!mounted) return;
    if (type == null) {
      final matches = data.habits.where((habit) => habit.id == id);
      if (matches.isEmpty) {
        _showReminderItemMissing();
        return;
      }
      await _editHabit(data, matches.first);
      return;
    }

    final matches = data.targets.where(
      (target) => target.id == id && target.type == type,
    );
    if (matches.isEmpty) {
      _showReminderItemMissing();
      return;
    }
    await _editTarget(data, type, matches.first);
  }

  void _showReminderItemMissing() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(Translations.of(context).growth.reminderItemMissing),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load = _repository.load();
    _watchTasks();
    _scheduleMidnight();
  }

  void _watchTasks() {
    _taskUpdates = TaskRepository().watchTasks().asyncMap((tasks) async {
      return (tasks: tasks, archived: await _repository.archivedTaskIds());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _midnight?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshDay();
  }

  void _refreshDay() {
    final today = growthToday();
    if (_today != today) setState(() => _today = today);
    _scheduleMidnight();
  }

  void _scheduleMidnight() {
    _midnight?.cancel();
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    _midnight = Timer(midnight.difference(now), _refreshDay);
  }

  Future<void> _save(GrowthData previous, GrowthData updated) async {
    if (!mounted || _saving) return;
    setState(() {
      _saving = true;
      if (updated.habits.every((habit) => habit.archivedFrom != null)) {
        _showAllHabits = false;
      }
      _load = Future.value(updated);
    });
    try {
      await _repository.save(updated);
    } catch (error, stack) {
      debugPrint('Failed to save Growth dashboard: $error\n$stack');
      if (!mounted) return;
      setState(() => _load = Future.value(previous));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(Translations.of(context).growth.saveFailed)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _editHabit(GrowthData data, [Habit? habit]) async {
    final result = await showDialog<Habit>(
      context: context,
      builder: (_) => GrowthEditor.habit(habit: habit),
    );
    if (result == null || !mounted) return;
    final habits = [...data.habits];
    if (habit == null) {
      habits.add(result);
    } else {
      habits[habits.indexOf(habit)] = result;
    }
    await _save(data, data.copyWith(habits: habits));
  }

  Future<void> _editTarget(
    GrowthData data,
    GrowthTargetType type, [
    GrowthTarget? target,
  ]) async {
    final result = await showDialog<GrowthTarget>(
      context: context,
      builder: (_) => GrowthEditor.target(targetType: type, target: target),
    );
    if (result == null || !mounted) return;
    final targets = [...data.targets];
    if (target == null) {
      targets.add(result);
    } else {
      targets[targets.indexOf(target)] = result;
    }
    await _save(data, data.copyWith(targets: targets));
  }

  void _logProgress(GrowthData data, GrowthTarget target, int change) {
    final targets = [...data.targets];
    targets[targets.indexOf(target)] = target.copyWith(
      completed: target.completed + change,
    );
    _save(data, data.copyWith(targets: targets));
  }

  Future<void> _editLinkedTasks(
    GrowthData data,
    GrowthTarget target,
    List<Task> tasks,
    Set<String> archived,
  ) async {
    final selected = {...target.taskIds};
    final missingIds = selected.difference(
      tasks.map((task) => task.id).toSet(),
    );
    final t = Translations.of(context).growth;
    final result = await showDialog<Set<String>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            target.type == GrowthTargetType.goal ? t.milestones : t.linkedTasks,
          ),
          scrollable: true,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(t.linkTasksHint),
              if (tasks.isEmpty && missingIds.isEmpty) Text(t.noTasksToLink),
              for (final task in tasks)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(task.title),
                  subtitle: Text(
                    task.isCompleted ? t.taskComplete : t.taskPending,
                  ),
                  value: selected.contains(task.id),
                  onChanged: (checked) => setDialogState(() {
                    if (checked == true) {
                      selected.add(task.id);
                    } else {
                      selected.remove(task.id);
                    }
                  }),
                ),
              for (final id in missingIds)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    archived.contains(id) ? t.archivedTask : t.unavailableTask,
                  ),
                  value: selected.contains(id),
                  onChanged: (checked) => setDialogState(() {
                    if (checked == true) {
                      selected.add(id);
                    } else {
                      selected.remove(id);
                    }
                  }),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, selected),
              child: Text(t.save),
            ),
          ],
        ),
      ),
    );
    if (result == null || !mounted) return;
    final targets = [...data.targets];
    targets[targets.indexOf(target)] = target.copyWith(taskIds: result);
    await _save(data, data.copyWith(targets: targets));
  }

  void _toggleHabit(GrowthData data, Habit habit, bool complete) {
    final today = growthToday();
    if (!habit.isScheduled(today)) return;
    final habits = [...data.habits];
    habits[habits.indexOf(habit)] = habit.checkIn(
      growthDayKey(today),
      complete,
    );
    _save(data, data.copyWith(habits: habits));
  }

  Future<void> _deleteHabit(GrowthData data, Habit habit) async {
    if (!await _confirmDelete(habit.title) || !mounted) return;
    final habits = [...data.habits];
    habits[habits.indexOf(habit)] = habit.archive(growthDayKey(growthToday()));
    await _save(data, data.copyWith(habits: habits));
  }

  Future<void> _deleteTarget(GrowthData data, GrowthTarget target) async {
    if (!await _confirmDelete(target.title) || !mounted) return;
    final targets = [...data.targets]..remove(target);
    await _save(data, data.copyWith(targets: targets));
  }

  Future<bool> _confirmDelete(String title) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) {
            final t = Translations.of(context).growth;
            return AlertDialog(
              title: Text(t.deleteTitle),
              content: Text(t.deleteMessage(name: title)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(t.cancel),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(t.delete),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  void _reorderHabits(
    GrowthData data,
    List<Habit> active,
    int oldIndex,
    int newIndex,
  ) {
    final habits = [...active];
    habits.insert(newIndex, habits.removeAt(oldIndex));
    habits.addAll(data.habits.where((habit) => habit.archivedFrom != null));
    _save(data, data.copyWith(habits: habits));
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final t = translations.growth;
    return SafeArea(
      child: FutureBuilder<GrowthData>(
        future: _load,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(t.loadFailed, textAlign: TextAlign.center),
                  TextButton(
                    onPressed: () => setState(() => _load = _repository.load()),
                    child: Text(t.retry),
                  ),
                ],
              ),
            );
          }
          final data = snapshot.data;
          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return StreamBuilder(
            stream: _taskUpdates,
            builder: (context, snapshot) {
              final taskData = snapshot.data;
              final tasks = taskData?.tasks ?? const <Task>[];
              final archived = taskData?.archived ?? const <String>{};
              final completed = {
                ...archived.difference(tasks.map((task) => task.id).toSet()),
                for (final task in tasks)
                  if (task.isCompleted) task.id,
              };
              return _dashboard(
                data,
                translations,
                tasks: tasks,
                completedTasks: completed,
                archivedTasks: archived,
                taskLinksReady: taskData != null && !snapshot.hasError,
                taskLinksFailed: snapshot.hasError,
              );
            },
          );
        },
      ),
    );
  }

  Widget _dashboard(
    GrowthData data,
    Translations translations, {
    required List<Task> tasks,
    required Set<String> completedTasks,
    required Set<String> archivedTasks,
    required bool taskLinksReady,
    required bool taskLinksFailed,
  }) {
    final t = translations.growth;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final stats = HabitStatistics(_today, data.habits);
    final active = data.habits
        .where((habit) => habit.archivedFrom == null)
        .toList();
    final today = active.where((habit) => habit.isScheduled(_today)).toList();

    return AbsorbPointer(
      absorbing: _saving,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              0,
            ),
            sliver: SliverList.list(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      child: const Icon(Icons.layers_rounded),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('LifeCraft', style: theme.textTheme.titleLarge),
                          Text(
                            translations.navigation.growth,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                GrowthOverview(statistics: stats),
                const SizedBox(height: AppSpacing.lg),
                _SectionHeading(
                  title: _showAllHabits ? t.allHabits : t.todayHabits,
                  count: growthCount(
                    context,
                    _showAllHabits ? active.length : today.length,
                  ),
                  actions: [
                    if (active.isNotEmpty)
                      TextButton(
                        onPressed: () =>
                            setState(() => _showAllHabits = !_showAllHabits),
                        child: Text(
                          _showAllHabits ? t.finishReorder : t.reorder,
                        ),
                      ),
                    TextButton.icon(
                      onPressed: () => _editHabit(data),
                      icon: const Icon(Icons.add),
                      label: Text(t.addHabit),
                    ),
                  ],
                ),
                if (today.isEmpty && !_showAllHabits)
                  _EmptyGrowthCard(
                    text: active.isEmpty ? t.emptyHabits : t.noHabitsToday,
                  ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: _showAllHabits
                ? SliverReorderableList(
                    itemCount: active.length,
                    itemBuilder: (context, index) => _habitCard(
                      data,
                      active[index],
                      stats,
                      dragIndex: index,
                    ),
                    onReorderItem: (oldIndex, newIndex) =>
                        _reorderHabits(data, active, oldIndex, newIndex),
                  )
                : SliverList.builder(
                    itemCount: today.length,
                    itemBuilder: (context, index) =>
                        _habitCard(data, today[index], stats),
                  ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverList.list(
              children: [
                if (taskLinksFailed)
                  TextButton(
                    onPressed: () => setState(_watchTasks),
                    child: Text(t.retryLinkedTasks),
                  ),
                for (final type in GrowthTargetType.values)
                  ..._targetSection(
                    data,
                    type,
                    t,
                    tasks: tasks,
                    completedTasks: completedTasks,
                    archivedTasks: archivedTasks,
                    taskLinksReady: taskLinksReady,
                  ),
                const SizedBox(height: AppSpacing.lg),
                Card(
                  color: semantic.searchSurface,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      children: [
                        Icon(Icons.format_quote_rounded, color: colors.primary),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            t.quote,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _habitCard(
    GrowthData data,
    Habit habit,
    HabitStatistics stats, {
    int? dragIndex,
  }) {
    final t = Translations.of(context).growth;
    final theme = Theme.of(context);
    final semantic = AppSemanticColors.of(context);
    final today = growthDayKey(_today);
    final scheduled = habit.isScheduled(_today);
    final checked = scheduled && habit.checkIns.contains(today);
    return Padding(
      key: ObjectKey(habit),
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Card(
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.xs,
            AppSpacing.sm,
            0,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              Semantics(
                label: habit.title,
                child: Checkbox(
                  value: checked,
                  fillColor: WidgetStateProperty.resolveWith(
                    (states) =>
                        states.contains(WidgetState.selected) && scheduled
                        ? semantic.completion
                        : null,
                  ),
                  checkColor: semantic.onCompletion,
                  onChanged: scheduled
                      ? (value) => _toggleHabit(data, habit, value!)
                      : null,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(habit.title, style: theme.textTheme.titleMedium),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        Text(
                          habit.scheduleOn(today) == HabitSchedule.weekdays
                              ? t.weekdays
                              : t.daily,
                        ),
                        Text(
                          t.habitStreak(
                            days: growthCount(
                              context,
                              stats.streak(habit: habit),
                            ),
                          ),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: semantic.warning,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _EntryMenu(
                onEdit: () => _editHabit(data, habit),
                onDelete: () => _deleteHabit(data, habit),
              ),
              if (dragIndex != null)
                ReorderableDragStartListener(
                  index: dragIndex,
                  child: const SizedBox(
                    width: 44,
                    height: 48,
                    child: Icon(Icons.drag_handle),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _targetSection(
    GrowthData data,
    GrowthTargetType type,
    Translations$growth$en t, {
    required List<Task> tasks,
    required Set<String> completedTasks,
    required Set<String> archivedTasks,
    required bool taskLinksReady,
  }) {
    final isGoal = type == GrowthTargetType.goal;
    final targets = data.targets
        .where((target) => target.type == type)
        .toList();
    return [
      const SizedBox(height: AppSpacing.lg),
      _SectionHeading(
        icon: isGoal ? Icons.outlined_flag : Icons.psychology_outlined,
        title: isGoal ? t.goals : t.skills,
        actions: [
          TextButton.icon(
            onPressed: () => _editTarget(data, type),
            icon: const Icon(Icons.add),
            label: Text(isGoal ? t.newGoal : t.newSkill),
          ),
        ],
      ),
      if (targets.isEmpty)
        _EmptyGrowthCard(text: isGoal ? t.emptyGoals : t.emptySkills)
      else
        for (final target in targets)
          _TargetCard(
            target: target,
            completed: target.effectiveCompleted(completedTasks),
            linkedDone: target.taskIds.intersection(completedTasks).length,
            onLog:
                (taskLinksReady || target.taskIds.isEmpty) &&
                    target.effectiveCompleted(completedTasks) < target.target
                ? () => _logProgress(data, target, 1)
                : null,
            onUndo: target.completed > 0
                ? () => _logProgress(data, target, -1)
                : null,
            onLinkTasks: taskLinksReady
                ? () => _editLinkedTasks(data, target, tasks, archivedTasks)
                : null,
            onEdit: () => _editTarget(data, type, target),
            onDelete: () => _deleteTarget(data, target),
          ),
    ];
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.actions,
    this.icon,
    this.count,
  });

  final String title;
  final List<Widget> actions;
  final IconData? icon;
  final String? count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            children: [
              if (icon != null) Icon(icon, color: colors.primary),
              Text(title, style: theme.textTheme.titleLarge),
              if (count != null)
                DecoratedBox(
                  decoration: AppDecorations.pill(
                    color: colors.primaryContainer,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: Text(
                      count!,
                      style: TextStyle(color: colors.onPrimaryContainer),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Wrap(children: actions),
      ],
    );
  }
}

class _EmptyGrowthCard extends StatelessWidget {
  const _EmptyGrowthCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            text,
            style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}

class _TargetCard extends StatelessWidget {
  const _TargetCard({
    required this.target,
    required this.completed,
    required this.linkedDone,
    required this.onLog,
    required this.onUndo,
    required this.onLinkTasks,
    required this.onEdit,
    required this.onDelete,
  });

  final GrowthTarget target;
  final int completed;
  final int linkedDone;
  final VoidCallback? onLog;
  final VoidCallback? onUndo;
  final VoidCallback? onLinkTasks;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).growth;
    final theme = Theme.of(context);
    final semantic = AppSemanticColors.of(context);
    final isGoal = target.type == GrowthTargetType.goal;
    final done = growthCount(context, completed);
    final progress = completed / target.target;
    final total = growthCount(context, target.target);
    final percent = t.percentComplete(
      percent: growthPercent(context, progress),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      target.title,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  _EntryMenu(onEdit: onEdit, onDelete: onDelete),
                ],
              ),
              Text(
                isGoal
                    ? t.goalProgress(done: done, target: total)
                    : t.skillProgress(done: done, target: total),
              ),
              const SizedBox(height: AppSpacing.sm),
              LinearProgressIndicator(
                value: progress,
                minHeight: AppSpacing.sm,
                borderRadius: BorderRadius.circular(AppRadii.pill),
                backgroundColor: semantic.progressTrack,
                color: isGoal ? theme.colorScheme.primary : semantic.warning,
                semanticsLabel: target.title,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(percent, style: theme.textTheme.labelMedium),
              if (target.taskIds.isNotEmpty)
                Text(
                  t.linkedTaskCount(
                    done: growthCount(context, linkedDone),
                    total: growthCount(context, target.taskIds.length),
                  ),
                ),
              Wrap(
                spacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TextButton.icon(
                    onPressed: onLog,
                    icon: const Icon(Icons.add),
                    label: Text(isGoal ? t.logProgress : t.logPractice),
                  ),
                  TextButton(
                    onPressed: onLinkTasks,
                    child: Text(isGoal ? t.milestones : t.linkedTasks),
                  ),
                  if (onUndo != null)
                    IconButton(
                      onPressed: onUndo,
                      tooltip: t.undoProgress,
                      icon: const Icon(Icons.undo),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _EntryAction { edit, delete }

class _EntryMenu extends StatelessWidget {
  const _EntryMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).growth;
    return PopupMenuButton<_EntryAction>(
      onSelected: (action) => switch (action) {
        _EntryAction.edit => onEdit(),
        _EntryAction.delete => onDelete(),
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: _EntryAction.edit, child: Text(t.edit)),
        PopupMenuItem(value: _EntryAction.delete, child: Text(t.delete)),
      ],
    );
  }
}
