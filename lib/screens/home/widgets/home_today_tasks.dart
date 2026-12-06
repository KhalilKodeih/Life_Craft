import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';

import '../../tasks/models/task_model.dart';
import '../../tasks/widgets/task_card.dart';

class HomeTodayTasks extends StatelessWidget {
  const HomeTodayTasks({
    super.key,
    required this.tasks,
    required this.onViewAll,
    required this.onToggle,
    required this.onTaskEdit,
    required this.onTaskDelete,
    this.onTaskTap,
  });

  final List<Task> tasks;
  final VoidCallback onViewAll;
  final ValueChanged<String> onToggle;
  final ValueChanged<Task> onTaskEdit;
  final ValueChanged<Task> onTaskDelete;
  final ValueChanged<Task>? onTaskTap;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).home;

    // CENTRALIZED THEME
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        // ==========================================
        // SECTION HEADER
        // ==========================================

        Row(
          children: [
            Expanded(
              child: Text(
                translations.todayTasks,

                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
            ),

            TextButton(
              onPressed: onViewAll,

              style: TextButton.styleFrom(foregroundColor: colors.primary),

              child: Text(translations.viewAll),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.md),

        // ==========================================
        // EMPTY STATE
        // ==========================================
        if (tasks.isEmpty)
          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(AppSpacing.xxl),

            decoration: BoxDecoration(
              color: colors.surface,

              borderRadius: BorderRadius.circular(AppRadii.lg),

              border: Border.all(color: colors.outline),
            ),

            child: Column(
              children: [
                Icon(
                  Icons.event_available_outlined,
                  size: 48,
                  color: colors.onSurfaceVariant,
                ),

                const SizedBox(height: AppSpacing.md),

                Text(
                  translations.noTodayTasks,

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: AppSpacing.sm),

                Text(
                  translations.noTodayTasksDescription,

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 13,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
        else
          // ==========================================
          // TODAY'S TASK CARDS
          // ==========================================
          ...tasks.map(
            (task) => TaskCard(
              key: ValueKey(task.id),

              task: task,

              // Toggle task completion independently.
              onToggle: () => onToggle(task.id),

              onEdit: () => onTaskEdit(task),
              onDelete: () => onTaskDelete(task),

              // Open the task details when tapping the card.
              onTap: onTaskTap == null ? null : () => onTaskTap!(task),
            ),
          ),
      ],
    );
  }
}
