import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../../../i18n/strings.g.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    this.onTap,
  });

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

    final normalizedPriority = task.priority.trim().toLowerCase();

    final normalizedCategory = task.category.trim().toLowerCase();

    final priorityLabel = priorityLabels[normalizedPriority] ?? task.priority;

    final categoryLabel = categoryLabels[normalizedCategory] ?? task.category;

    final completed = task.isCompleted;
    final description = task.description?.trim() ?? '';

    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;

    final completedSurface = isDark
        ? colors.surfaceContainer
        : const Color(0xFFF2F3FC);

    final mutedText = isDark ? colors.onSurfaceVariant : Colors.black54;

    final borderColor = isDark
        ? colors.outlineVariant
        : const Color(0xFFE4E5EF);

    // Format the date according to the application locale.
    final formattedDate = MaterialLocalizations.of(context)
        .formatMediumDate(task.dueDate.toLocal());

    // Format the optional due time.
    final formattedTime = task.dueTime?.format(context);

    Color priorityColor;

    switch (normalizedPriority) {
      case 'high':
        priorityColor = Colors.red.shade700;
        break;

      case 'medium':
        priorityColor = Colors.orange.shade800;
        break;

      default:
        priorityColor = Colors.blueGrey;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: completed ? completedSurface : colors.surface,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
          side: BorderSide(color: borderColor),
        ),

        clipBehavior: Clip.antiAlias,

        // Make the entire task card clickable.
        child: InkWell(
          onTap: onTap,

          borderRadius: BorderRadius.circular(17),

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // COMPLETION CHECKBOX
                SizedBox(
                  width: 48,
                  height: 48,

                  child: Semantics(
                    checked: completed,
                    button: true,

                    child: InkWell(
                      onTap: onToggle,

                      borderRadius: BorderRadius.circular(10),

                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),

                          width: 30,
                          height: 30,

                          decoration: BoxDecoration(
                            color: completed
                                ? Colors.green.shade800
                                : colors.surface,

                            border: Border.all(
                              color: completed
                                  ? Colors.green.shade800
                                  : isDark
                                  ? colors.outline
                                  : const Color(0xFFE2E2ED),

                              width: 2,
                            ),

                            borderRadius: BorderRadius.circular(7),
                          ),

                          child: completed
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 20,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 6),

                // TASK INFORMATION
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // PRIORITY AND DIRECTIONAL ARROW
                      Row(
                        children: [
                          Flexible(
                            child: Container(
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
                          ),

                          const Spacer(),

                          if (onTap != null)
                            Icon(
                              Directionality.of(context) == TextDirection.rtl
                                  ? Icons.chevron_left
                                  : Icons.chevron_right,

                              color: mutedText,
                              size: 22,
                            ),
                        ],
                      ),

                      const SizedBox(height: 9),

                      // TASK TITLE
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

                      // OPTIONAL TASK DESCRIPTION
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 6),

                        Text(
                          description,

                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,

                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: mutedText,
                          ),
                        ),
                      ],

                      const SizedBox(height: 10),

                      // CATEGORY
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

                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurface,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // SEPARATOR
                      Divider(height: 1, thickness: 1, color: borderColor),

                      const SizedBox(height: 10),

                      // DUE DATE AND OPTIONAL TIME
                      Wrap(
                        spacing: 16,
                        runSpacing: 8,

                        crossAxisAlignment: WrapCrossAlignment.center,

                        children: [
                          // DUE DATE
                          Row(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                size: 15,
                                color: mutedText,
                              ),

                              const SizedBox(width: 6),

                              Flexible(
                                child: Text(
                                  formattedDate,

                                  style: TextStyle(
                                    fontSize: 12,
                                    color: mutedText,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // DUE TIME — ONLY IF SELECTED
                          if (formattedTime != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: 16,
                                  color: mutedText,
                                ),

                                const SizedBox(width: 6),

                                Flexible(
                                  child: Text(
                                    formattedTime,

                                    style: TextStyle(
                                      fontSize: 12,
                                      color: mutedText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
