import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class DocumentsHeader extends StatelessWidget {
  const DocumentsHeader({
    super.key,
    this.onNotificationsPressed,
    this.onProfilePressed,
  });

  final VoidCallback? onNotificationsPressed;
  final VoidCallback? onProfilePressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final translations = Translations.of(context);

    return Row(
      children: [
        // APP LOGO
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          child: Icon(Icons.layers_rounded, color: colors.onPrimary, size: 26),
        ),

        const SizedBox(width: AppSpacing.md),

        // APP NAME AND PAGE TITLE
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LifeCraft',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
              Text(
                translations.navigation.documents,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),

        // NOTIFICATIONS
        IconButton(
          onPressed: onNotificationsPressed,
          icon: Icon(
            Icons.notifications_none_rounded,
            color: colors.onSurfaceVariant,
          ),
        ),

        const SizedBox(width: AppSpacing.xs),

        // PROFILE
        Material(
          color: semantic.avatarSurface,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onProfilePressed,
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(Icons.person_outline_rounded, color: colors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
