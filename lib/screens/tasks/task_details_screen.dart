import 'package:flutter/material.dart';

import '../../database/repositories/task_repository.dart';
import '../../i18n/strings.g.dart';
import '../../theme/app_theme.dart';
import 'models/task_model.dart';
import 'widgets/add_task_sheet.dart';

class TaskDetailsPage extends StatefulWidget {
  const TaskDetailsPage({super.key, required this.task, required this.onEdit});

  final Task task;
  final Future<TaskEditResult?> Function(Task) onEdit;

  @override
  State<TaskDetailsPage> createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage> {
  late final Stream<Task?> _taskUpdates = TaskRepository().watchTasks().map((
    tasks,
  ) {
    for (final task in tasks) {
      if (task.id == widget.task.id) return task;
    }
    return null;
  });

  Future<void> _editTask(Task task) async {
    final result = await widget.onEdit(task);
    if (!mounted || result != TaskEditResult.deleted) return;

    if (ModalRoute.of(context)?.isCurrent == true) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).tasks;
    final theme = Theme.of(context);
    final dates = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(),
      body: StreamBuilder<Task?>(
        stream: _taskUpdates,
        initialData: widget.task,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(t.taskLoadError));
          }

          final task = snapshot.data;
          if (task == null) {
            return Center(child: Text(t.noTasks));
          }

          final description = task.description?.trim();
          final priority = switch (task.priority.trim().toLowerCase()) {
            'high' => t.priorities.high,
            'medium' => t.priorities.medium,
            'low' => t.priorities.low,
            _ => task.priority,
          };
          final category = switch (task.category.trim().toLowerCase()) {
            'work' => t.categories.work,
            'study' => t.categories.study,
            'health' => t.categories.health,
            'personal' => t.categories.personal,
            'other' => t.categories.other,
            _ => task.category,
          };

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              Text(task.title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.lg),
              Text(t.taskDescription, style: theme.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              Text(
                description == null || description.isEmpty ? '—' : description,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.priority),
                subtitle: Text(priority),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.category),
                subtitle: Text(category),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.dueDate),
                subtitle: Text(dates.formatFullDate(task.dueDate.toLocal())),
              ),
              const SizedBox(height: AppSpacing.lg),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FilledButton.icon(
                  onPressed: () => _editTask(task),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(t.editTask),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
