import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';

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
    final colors = Theme.of(context).colorScheme;

    final pendingTasks = totalTasks - completedTasks;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _SummaryCard(
            icon: Icons.assignment_outlined,
            label: translations.todayTasks,
            count: totalTasks,
            color: colors.primary,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _SummaryCard(
            icon: Icons.check_circle_outline,
            label: translations.completed,
            count: completedTasks,
            color: Colors.green,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _SummaryCard(
            icon: Icons.schedule_outlined,
            label: translations.pending,
            count: pendingTasks,
            color: Colors.orange,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
  });

  final IconData icon;
  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 23),
          ),

          const SizedBox(height: 12),

          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            label,
            style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
