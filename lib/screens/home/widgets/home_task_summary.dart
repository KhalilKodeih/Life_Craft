import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';

class HomeTaskSummary extends StatelessWidget {
  const HomeTaskSummary({
    super.key,
    required this.totalTasks,
    required this.completedTasks,
  });

  final int totalTasks;
  final int completedTasks;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).home;

    // CENTRALIZED THEME
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    final pendingTasks = totalTasks - completedTasks;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        // TOTAL TASKS
        Expanded(
          child: _SummaryCard(
            icon: Icons.assignment_outlined,
            label: translations.todayTasks,
            count: totalTasks,
            color: colors.primary,
            backgroundColor: semantic.primarySoft,
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // COMPLETED TASKS
        Expanded(
          child: _SummaryCard(
            icon: Icons.check_circle_outline,
            label: translations.completed,
            count: completedTasks,
            color: semantic.success,
            backgroundColor: semantic.successSoft,
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // PENDING TASKS
        Expanded(
          child: _SummaryCard(
            icon: Icons.schedule_outlined,
            label: translations.pending,
            count: pendingTasks,
            color: semantic.warning,
            backgroundColor: semantic.warningSoft,
          ),
        ),
      ],
    );
  }
}

// ==========================================
// REUSABLE SUMMARY CARD
// ==========================================

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
    required this.backgroundColor,
  });

  final IconData icon;
  final String label;
  final int count;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),

      decoration: BoxDecoration(
        color: colors.surface,

        borderRadius: BorderRadius.circular(AppRadii.lg),

        border: Border.all(color: colors.outline),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // STATUS ICON
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),

            decoration: BoxDecoration(
              color: backgroundColor,

              borderRadius: BorderRadius.circular(AppRadii.md),
            ),

            child: Icon(icon, color: color, size: 23),
          ),

          const SizedBox(height: AppSpacing.md),

          // TASK COUNT
          Text(
            count.toString(),

            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          // CARD LABEL
          Text(
            label,

            style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
