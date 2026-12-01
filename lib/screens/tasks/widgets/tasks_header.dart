import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';

class TasksHeader extends StatelessWidget {
  const TasksHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    // CENTRALIZED THEME
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.md,
      ),

      color: colors.surface,

      child: Row(
        children: [
          // APPLICATION LOGO
          Container(
            width: 40,
            height: 40,

            color: semantic.avatarSurface,

            child: Center(
              child: Text('img', style: TextStyle(color: colors.onSurface)),
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          // APPLICATION NAME AND PAGE TITLE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'LifeCraft',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                Text(
                  translations.navigation.tasks,
                  style: TextStyle(
                    fontSize: 13,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          // NOTIFICATIONS
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_none,
              size: 27,
              color: colors.onSurface,
            ),
          ),

          // PROFILE AVATAR
          CircleAvatar(
            radius: 20,
            backgroundColor: semantic.avatarSurface,
            child: Icon(Icons.person, color: colors.onSurface),
          ),
        ],
      ),
    );
  }
}
