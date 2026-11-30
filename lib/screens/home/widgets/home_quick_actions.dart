import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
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

    return Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            icon: Icons.add_task,
            label: translations.home.quickActions.task,
            color: const Color(0xFFE5E0FF),
            iconColor: AppColors.primary,
            onTap: onAddTask,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _QuickActionButton(
            icon: Icons.flag_outlined,
            label: translations.home.quickActions.goal,
            color: const Color(0xFFD1FFED),
            iconColor: Colors.teal,
            onTap: () => onNavigate(2),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _QuickActionButton(
            icon: Icons.description_outlined,
            label: translations.home.quickActions.document,
            color: const Color(0xFFDCE8FF),
            iconColor: Colors.blueGrey,
            onTap: () => onNavigate(3),
          ),
        ),
      ],
    );
  }
}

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
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          child: Column(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: color,
                child: Icon(icon, color: iconColor, size: 24),
              ),

              const SizedBox(height: 10),

              Text(
                '+ $label',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
