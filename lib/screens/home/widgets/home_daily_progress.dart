import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';

class HomeDailyProgress extends StatelessWidget {
  const HomeDailyProgress({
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

    // CALCULATE DAILY PROGRESS
    final double progress = totalTasks == 0
        ? 0.0
        : (completedTasks / totalTasks).clamp(0.0, 1.0).toDouble();

    final percentage = (progress * 100).round();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),

      decoration: BoxDecoration(
        color: colors.surface,

        borderRadius: BorderRadius.circular(AppRadii.card),

        border: Border.all(color: colors.outline),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // ==========================================
          // PROGRESS HEADER
          // ==========================================

          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),

                decoration: BoxDecoration(
                  color: colors.primaryContainer,

                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),

                child: Icon(
                  Icons.insights_outlined,
                  color: colors.onPrimaryContainer,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Text(
                  translations.dailyProgress,

                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ),

              // PROGRESS PERCENTAGE
              Text(
                '$percentage%',

                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: colors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // ==========================================
          // PROGRESS INDICATOR
          // ==========================================
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.pill),

            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,

              backgroundColor: semantic.progressTrack,

              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ==========================================
          // PROGRESS DESCRIPTION
          // ==========================================
          Text(
            translations.progressDescription(
              completed: completedTasks,
              total: totalTasks,
            ),

            style: TextStyle(fontSize: 13, color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
