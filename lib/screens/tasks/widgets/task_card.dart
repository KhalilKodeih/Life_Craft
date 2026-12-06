import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';

enum _TaskCardAction { edit, delete }

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
  });

  // ==========================================
  // LOCALIZED OVERDUE DURATION
  // ==========================================

  String _getOverdueLabel(BuildContext context) {
    final translations = Translations.of(context).tasks;

    final duration = task.overdueDuration;
    final days = task.daysOverdue;

    if (days > 0) {
      if (days == 1) {
        return translations.oneDayOverdue;
      }

      return translations.daysOverdue(days: days);
    }

    if (duration.inHours > 0) {
      final hours = duration.inHours;

      if (hours == 1) {
        return translations.oneHourOverdue;
      }

      return translations.hoursOverdue(hours: hours);
    }

    if (duration.inMinutes > 0) {
      final minutes = duration.inMinutes;

      if (minutes == 1) {
        return translations.oneMinuteOverdue;
      }

      return translations.minutesOverdue(minutes: minutes);
    }

    return translations.justOverdue;
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;

    // ==========================================
    // CENTRALIZED THEME
    // ==========================================

    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    // ==========================================
    // LOCALIZED LABELS
    // ==========================================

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

    // ==========================================
    // CENTRALIZED OVERDUE STATUS
    // ==========================================

    final isOverdue = task.isOverdue;

    final overdueLabel = isOverdue ? _getOverdueLabel(context) : '';

    // ==========================================
    // SEMANTIC COLORS
    // ==========================================

    final completedSurface = semantic.doneSurface;

    final mutedText = colors.onSurfaceVariant;

    final borderColor = colors.outline;

    final overdueColor = semantic.danger;

    final overdueBackground = semantic.dangerSoft;

    final cardBorderColor = isOverdue ? overdueColor : borderColor;

    final dateTextColor = isOverdue ? overdueColor : mutedText;

    // ==========================================
    // LOCALIZED DATE AND TIME
    // ==========================================

    final formattedDate = MaterialLocalizations.of(context)
        .formatMediumDate(task.dueDate.toLocal());

    final formattedTime = task.dueTime?.format(context);

    // ==========================================
    // PRIORITY COLORS
    // ==========================================

    final Color priorityColor;
    final Color priorityTextColor;

    switch (normalizedPriority) {
      case 'high':
        priorityColor = semantic.priorityHigh;
        priorityTextColor = semantic.onPriorityHigh;
        break;

      case 'medium':
        priorityColor = semantic.priorityMedium;
        priorityTextColor = semantic.onPriorityMedium;
        break;

      default:
        priorityColor = semantic.priorityLow;
        priorityTextColor = semantic.onPriorityLow;
    }

    // ==========================================
    // TASK CARD
    // ==========================================

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),

      child: Material(
        color: completed ? completedSurface : colors.surface,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),

          side: BorderSide(color: cardBorderColor, width: isOverdue ? 1.5 : 1),
        ),

        clipBehavior: Clip.antiAlias,

        // Make the entire task card clickable.
        child: InkWell(
          onTap: onTap,

          borderRadius: BorderRadius.circular(AppRadii.card),

          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ==========================================
                // COMPLETION CHECKBOX
                // ==========================================

                SizedBox(
                  width: 48,
                  height: 48,

                  child: Semantics(
                    checked: completed,
                    button: true,

                    child: InkWell(
                      onTap: onToggle,

                      borderRadius: BorderRadius.circular(AppRadii.md),

                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),

                          width: 30,
                          height: 30,

                          decoration: BoxDecoration(
                            color: completed
                                ? semantic.completion
                                : colors.surface,

                            border: Border.all(
                              color: completed
                                  ? semantic.completion
                                  : colors.outline,

                              width: 2,
                            ),

                            borderRadius: BorderRadius.circular(
                              AppRadii.checkbox,
                            ),
                          ),

                          child: completed
                              ? Icon(
                                  Icons.check,
                                  color: semantic.onCompletion,
                                  size: 20,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.sm),

                // ==========================================
                // TASK INFORMATION
                // ==========================================
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // ==========================================
                      // PRIORITY, OVERDUE BADGE AND ACTIONS
                      // ==========================================

                      Row(
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.xs,

                              crossAxisAlignment: WrapCrossAlignment.center,

                              children: [
                                // PRIORITY BADGE
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.xs,
                                  ),

                                  decoration: AppDecorations.pill(
                                    color: priorityColor,
                                  ),

                                  child: Text(
                                    priorityLabel,

                                    style: TextStyle(
                                      color: priorityTextColor,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                // OVERDUE BADGE
                                if (isOverdue)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.md,
                                      vertical: AppSpacing.xs,
                                    ),

                                    decoration: AppDecorations.pill(
                                      color: overdueBackground,
                                    ),

                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,

                                      children: [
                                        Icon(
                                          Icons.warning_amber_rounded,
                                          size: 14,
                                          color: overdueColor,
                                        ),

                                        const SizedBox(width: AppSpacing.xs),

                                        Flexible(
                                          child: Text(
                                            translations.overdue,

                                            style: TextStyle(
                                              color: overdueColor,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          PopupMenuButton<_TaskCardAction>(
                            tooltip: MaterialLocalizations.of(
                              context,
                            ).showMenuTooltip,
                            icon: Icon(
                              Icons.more_vert_rounded,
                              color: mutedText,
                            ),
                            onSelected: (action) {
                              switch (action) {
                                case _TaskCardAction.edit:
                                  onEdit();
                                  break;
                                case _TaskCardAction.delete:
                                  onDelete();
                                  break;
                              }
                            },
                            itemBuilder: (_) => [
                              PopupMenuItem(
                                value: _TaskCardAction.edit,
                                child: Row(
                                  children: [
                                    const Icon(Icons.edit_outlined),
                                    const SizedBox(width: AppSpacing.md),
                                    Flexible(child: Text(translations.editTask)),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: _TaskCardAction.delete,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.delete_outline_rounded,
                                      color: colors.error,
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Flexible(
                                      child: Text(
                                        translations.delete,
                                        style: TextStyle(color: colors.error),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: AppSpacing.sm),

                      // ==========================================
                      // TASK TITLE
                      // ==========================================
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

                      // ==========================================
                      // OPTIONAL DESCRIPTION
                      // ==========================================
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),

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

                      const SizedBox(height: AppSpacing.md),

                      // ==========================================
                      // CATEGORY
                      // ==========================================
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),

                        decoration: BoxDecoration(
                          color: semantic.flowSurface,

                          borderRadius: BorderRadius.circular(AppRadii.sm),
                        ),

                        child: Text(
                          categoryLabel,

                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurface,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppSpacing.md),

                      // SEPARATOR
                      Divider(height: 1, thickness: 1, color: borderColor),

                      const SizedBox(height: AppSpacing.md),

                      // ==========================================
                      // DUE DATE AND OPTIONAL TIME
                      // ==========================================
                      Wrap(
                        spacing: AppSpacing.lg,
                        runSpacing: AppSpacing.sm,

                        crossAxisAlignment: WrapCrossAlignment.center,

                        children: [
                          // DUE DATE
                          Row(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                size: 15,
                                color: dateTextColor,
                              ),

                              const SizedBox(width: AppSpacing.xs),

                              Flexible(
                                child: Text(
                                  formattedDate,

                                  style: TextStyle(
                                    fontSize: 12,
                                    color: dateTextColor,

                                    fontWeight: isOverdue
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // DUE TIME
                          if (formattedTime != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: 16,
                                  color: dateTextColor,
                                ),

                                const SizedBox(width: AppSpacing.xs),

                                Flexible(
                                  child: Text(
                                    formattedTime,

                                    style: TextStyle(
                                      fontSize: 12,
                                      color: dateTextColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),

                      // ==========================================
                      // DYNAMIC OVERDUE DURATION
                      // ==========================================
                      if (isOverdue) ...[
                        const SizedBox(height: AppSpacing.md),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            Icon(Icons.schedule, size: 16, color: overdueColor),

                            const SizedBox(width: AppSpacing.xs),

                            Expanded(
                              child: Text(
                                overdueLabel,

                                style: TextStyle(
                                  fontSize: 12,
                                  color: overdueColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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
