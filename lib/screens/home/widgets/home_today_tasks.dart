import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../tasks/models/task_model.dart';
import '../../tasks/widgets/task_card.dart';

class HomeTodayTasks extends StatelessWidget {
  const HomeTodayTasks({
    super.key,
    required this.tasks,
    required this.onViewAll,
    required this.onToggle,
    this.onTaskTap,
  });

  final List<Task> tasks;
  final VoidCallback onViewAll;
  final ValueChanged<String> onToggle;
  final ValueChanged<Task>? onTaskTap;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).home;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SECTION HEADER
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

            TextButton(onPressed: onViewAll, child: Text(translations.viewAll)),
          ],
        ),

        const SizedBox(height: 12),

        // EMPTY STATE
        if (tasks.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.event_available_outlined,
                  size: 48,
                  color: colors.onSurfaceVariant,
                ),

                const SizedBox(height: 12),

                Text(
                  translations.noTodayTasks,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: 8),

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
          // TODAY'S TASK CARDS
          ...tasks.map(
            (task) => TaskCard(
              key: ValueKey(task.id),

              task: task,

              // Toggle task completion independently.
              onToggle: () => onToggle(task.id),

              // Open the task editor when tapping the card.
              onTap: onTaskTap == null ? null : () => onTaskTap!(task),
            ),
          ),
      ],
    );
  }
}
