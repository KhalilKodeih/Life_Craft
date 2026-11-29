import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../../../i18n/strings.g.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;

  const TaskCard({super.key, required this.task, required this.onToggle});

  static const Color primaryColor = Color(0xFF4338CA);

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;

    final priorityLabels = {
      'low': translations.priorities.low,
      'medium': translations.priorities.medium,
      'high': translations.priorities.high,
    };

    final categoryLabels = {
      'work': translations.categories.work,
      'study': translations.categories.study,
      'health': translations.categories.health,
      'personal': translations.categories.personal,
      'other': translations.categories.other,
    };

    final priorityLabel =
        priorityLabels[task.priority.toLowerCase()] ?? task.priority;

    final categoryLabel =
        categoryLabels[task.category.toLowerCase()] ?? task.category;

    final bool completed = task.isCompleted;
    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;

    final completedSurface = isDark
        ? colors.surfaceContainer
        : const Color(0xFFF2F3FC);

    Color priorityColor;

    switch (task.priority) {
      case 'High':
        priorityColor = Colors.red.shade700;
        break;
      case 'Medium':
        priorityColor = Colors.orange;
        break;
      default:
        priorityColor = Colors.blueGrey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: completed ? completedSurface : colors.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: isDark ? colors.outlineVariant : const Color(0xFFE4E5EF),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Completion checkbox
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: completed ? Colors.green.shade800 : colors.surface,
                border: Border.all(
                  color: completed
                      ? Colors.green.shade800
                      : (isDark ? colors.outline : const Color(0xFFE2E2ED)),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(7),
              ),
              child: completed
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : null,
            ),
          ),

          const SizedBox(width: 12),

          // Task information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: priorityColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        priorityLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                    decoration: completed
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),

                const SizedBox(height: 8),

                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? colors.surfaceContainerHighest
                            : const Color(0xFFE5EDFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        categoryLabel,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),

                    if (task.dueTime != null)
                      Text(
                        task.dueTime!.format(context),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? colors.onSurfaceVariant
                              : Colors.black54,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
