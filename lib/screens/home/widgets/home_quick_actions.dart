import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({
    super.key,
    required this.onNavigate,
    required this.onAddTask,
  });

  final ValueChanged<int> onNavigate;
  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    // CENTRALIZED THEME
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    return Row(
      children: [
        // ADD TASK
        Expanded(
          child: _QuickActionButton(
            icon: Icons.add_task,
            label: translations.home.quickActions.task,
            color: semantic.lavender,
            iconColor: colors.primary,
            onTap: onAddTask,
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // ADD GOAL
        Expanded(
          child: _QuickActionButton(
            icon: Icons.flag_outlined,
            label: translations.home.quickActions.goal,
            color: semantic.successSoft,
            iconColor: semantic.success,
            onTap: () => onNavigate(2),
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // ADD DOCUMENT
        Expanded(
          child: _QuickActionButton(
            icon: Icons.description_outlined,
            label: translations.home.quickActions.document,
            color: semantic.flowSurface,
            iconColor: colors.onSurfaceVariant,
            onTap: () => onNavigate(3),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// REUSABLE QUICK ACTION BUTTON
// ==========================================

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,

      borderRadius: BorderRadius.circular(AppRadii.lg),

      child: InkWell(
        onTap: onTap,

        borderRadius: BorderRadius.circular(AppRadii.lg),

        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.lg,
            horizontal: AppSpacing.xs,
          ),

          child: Column(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: color,

                child: Icon(icon, color: iconColor, size: 24),
              ),

              const SizedBox(height: AppSpacing.sm),

              Text(
                '+ $label',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
