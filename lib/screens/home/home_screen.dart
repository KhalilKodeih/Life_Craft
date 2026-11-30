import 'dart:async';

import 'package:flutter/material.dart';

import '../../database/repositories/task_repository.dart';
import '../../i18n/strings.g.dart';
import '../../theme/theme_controller.dart';

import '../tasks/models/task_model.dart';
import '../tasks/widgets/add_task_sheet.dart';

import 'widgets/home_quick_actions.dart';
import 'widgets/theme_switcher.dart';
import 'widgets/home_task_summary.dart';
import 'widgets/home_daily_progress.dart';
import 'widgets/home_today_tasks.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.onNavigate,
    required this.themeController,
    this.userName,
  });

  final ValueChanged<int> onNavigate;
  final ThemeController themeController;
  final String? userName;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _repository = TaskRepository();

  StreamSubscription<List<Task>>? _taskSubscription;

  List<Task> _tasks = [];

  final Set<String> _updatingTaskIds = {};

  bool _isLoading = true;
  bool _hasError = false;
  bool _isTaskSheetOpen = false;

  int _loadGeneration = 0;

  @override
  void initState() {
    super.initState();

    _loadTasks();
  }

  @override
  void dispose() {
    _taskSubscription?.cancel();

    super.dispose();
  }

  // LOAD AND WATCH TASKS
  Future<void> _loadTasks() async {
    final generation = ++_loadGeneration;

    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      await _taskSubscription?.cancel();

      if (!mounted || generation != _loadGeneration) return;

      bool receivedStreamEvent = false;

      // Listen for database changes.
      _taskSubscription = _repository.watchTasks().listen(
        (tasks) {
          if (!mounted || generation != _loadGeneration) return;

          receivedStreamEvent = true;

          setState(() {
            _tasks = tasks;
            _isLoading = false;
            _hasError = false;
          });
        },
        onError: (Object error) {
          if (!mounted || generation != _loadGeneration) return;

          receivedStreamEvent = true;

          debugPrint('Home task stream error: $error');

          setState(() {
            _isLoading = false;
            _hasError = true;
          });
        },
      );

      // Retrieve previously saved tasks.
      final tasks = await _repository.getAllTasks();

      if (!mounted || generation != _loadGeneration || receivedStreamEvent) {
        return;
      }

      setState(() {
        _tasks = tasks;
        _isLoading = false;
        _hasError = false;
      });

      debugPrint('Home loaded ${tasks.length} task(s).');
    } catch (error) {
      debugPrint('Home failed to load tasks: $error');

      if (!mounted || generation != _loadGeneration) return;

      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  // GET TODAY'S TASKS
  List<Task> _getTodayTasks() {
    final now = DateTime.now();

    return _tasks.where((task) {
      final dueDate = task.dueDate.toLocal();

      return dueDate.year == now.year &&
          dueDate.month == now.month &&
          dueDate.day == now.day;
    }).toList();
  }

  // UPDATE TASK COMPLETION
  Future<void> _toggleTask(String id) async {
    // Prevent conflicting updates while a task sheet is open.
    if (_updatingTaskIds.contains(id) || _isTaskSheetOpen) {
      return;
    }

    _updatingTaskIds.add(id);

    try {
      await _repository.toggleTaskCompletion(id);

      debugPrint('Home task completion updated: $id');
    } catch (error) {
      debugPrint('Home task update failed: $error');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.taskUpdateError)));
    } finally {
      _updatingTaskIds.remove(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final translations = Translations.of(context);

    final currentHour = DateTime.now().hour;
    final String greeting;

    // DYNAMIC GREETING
    if (currentHour >= 5 && currentHour < 12) {
      greeting = translations.home.goodMorning;
    } else if (currentHour >= 12 && currentHour < 17) {
      greeting = translations.home.goodAfternoon;
    } else {
      greeting = translations.home.goodEvening;
    }

    final name = widget.userName?.trim() ?? '';

    final greetingText = name.isEmpty ? '$greeting 👋' : '$greeting, $name 👋';

    // CALCULATE TODAY'S TASK STATISTICS
    final todayTasks = _getTodayTasks();

    final totalTasks = todayTasks.length;

    final completedTasks = todayTasks.where((task) => task.isCompleted).length;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // HOME HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  'LifeCraft',

                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    // LANGUAGE SWITCHER
                    PopupMenuButton<AppLocale>(
                      icon: const Icon(Icons.language),

                      tooltip: translations.language.changeLanguage,

                      initialValue: LocaleSettings.currentLocale,

                      onSelected: (locale) async {
                        await LocaleSettings.setLocale(locale);
                      },

                      itemBuilder: (context) => const [
                        PopupMenuItem<AppLocale>(
                          value: AppLocale.en,
                          child: Text('English'),
                        ),

                        PopupMenuItem<AppLocale>(
                          value: AppLocale.ar,
                          child: Text('العربية'),
                        ),
                      ],
                    ),

                    // THEME SWITCHER
                    ThemeSwitcher(themeController: widget.themeController),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // GREETING
            Text(
              greetingText,

              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              translations.home.readyForToday,

              style: TextStyle(fontSize: 16, color: colors.onSurfaceVariant),
            ),

            const SizedBox(height: 24),

            // TASK SUMMARY AND DAILY PROGRESS
            if (!_isLoading && !_hasError) ...[
              HomeTaskSummary(
                totalTasks: totalTasks,
                completedTasks: completedTasks,
              ),

              const SizedBox(height: 20),

              HomeDailyProgress(
                totalTasks: totalTasks,
                completedTasks: completedTasks,
              ),

              const SizedBox(height: 24),
            ],

            // QUICK ACTIONS
            HomeQuickActions(
              onNavigate: widget.onNavigate,
              onAddTask: _showAddTaskSheet,
            ),

            const SizedBox(height: 30),

            // LOADING, ERROR OR TODAY'S TASKS
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),

                child: Center(child: CircularProgressIndicator()),
              )
            else if (_hasError)
              _buildErrorState(context)
            else
              HomeTodayTasks(
                tasks: todayTasks,

                // Navigate to the Tasks page.
                onViewAll: () => widget.onNavigate(1),

                // Toggle completion independently.
                onToggle: (id) {
                  _toggleTask(id);
                },

                // Open the task editor.
                onTaskTap: (task) {
                  _showEditTaskSheet(task);
                },
              ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // DATABASE ERROR STATE
  Widget _buildErrorState(BuildContext context) {
    final translations = Translations.of(context).tasks;
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Column(
        children: [
          Icon(Icons.error_outline, size: 48, color: colors.error),

          const SizedBox(height: 16),

          Text(
            translations.taskLoadError,

            textAlign: TextAlign.center,

            style: TextStyle(color: colors.onSurfaceVariant),
          ),

          const SizedBox(height: 12),

          TextButton(onPressed: _loadTasks, child: Text(translations.retry)),
        ],
      ),
    );
  }

  // OPEN ADD TASK SHEET
  Future<void> _showAddTaskSheet() async {
    // Prevent multiple sheets from opening.
    if (_isTaskSheetOpen) return;

    _isTaskSheetOpen = true;

    FocusScope.of(context).unfocus();

    try {
      final savedTitle = await showModalBottomSheet<String>(
        context: context,

        isScrollControlled: true,

        backgroundColor: Colors.transparent,

        builder: (_) => const AddTaskSheet(),
      );

      if (!mounted || savedTitle == null) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(translations.taskSaved(title: savedTitle))),
      );
    } finally {
      _isTaskSheetOpen = false;
    }
  }

  // OPEN EDIT TASK SHEET
  Future<void> _showEditTaskSheet(Task task) async {
    // Prevent duplicate sheets and conflicting updates.
    if (_isTaskSheetOpen || _updatingTaskIds.contains(task.id)) {
      return;
    }

    _isTaskSheetOpen = true;

    FocusScope.of(context).unfocus();

    try {
      // Retrieve the latest task from the database.
      final latestTask = await _repository.getTaskById(task.id);

      if (!mounted) return;

      if (latestTask == null) {
        throw StateError('Task not found.');
      }

      await showModalBottomSheet<String>(
        context: context,

        isScrollControlled: true,

        backgroundColor: Colors.transparent,

        // Prevent accidental dismissal.
        isDismissible: false,
        enableDrag: false,

        builder: (_) => AddTaskSheet(task: latestTask),
      );

      // No manual refresh is required.
      // The database stream updates the task list,
      // task summary and daily progress automatically.
    } catch (error) {
      debugPrint('Home failed to open task editor: $error');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.taskLoadError)));
    } finally {
      _isTaskSheetOpen = false;
    }
  }
}
