import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';
import '../../../theme/theme_controller.dart';

class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key, required this.themeController});

  final ThemeController themeController;

  // ==========================================
  // THEME ICON
  // ==========================================

  IconData _getThemeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Icons.light_mode_outlined;

      case ThemeMode.dark:
        return Icons.dark_mode_outlined;

      case ThemeMode.system:
        return Icons.settings_brightness_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,

      builder: (context, child) {
        // LOCALIZATION
        final translations = Translations.of(context).theme;

        // CENTRALIZED THEME
        final colors = Theme.of(context).colorScheme;

        final currentMode = themeController.themeMode;

        return PopupMenuButton<ThemeMode>(
          tooltip: translations.changeTheme,

          initialValue: currentMode,

          // MENU APPEARANCE
          color: colors.surface,

          surfaceTintColor: colors.surface.withValues(alpha: 0),

          menuPadding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),

            side: BorderSide(color: colors.outline),
          ),

          // CURRENT THEME ICON
          icon: Icon(_getThemeIcon(currentMode), color: colors.onSurface),

          // UPDATE THEME
          onSelected: themeController.setThemeMode,

          // THEME OPTIONS
          itemBuilder: (context) => [
            // LIGHT MODE
            CheckedPopupMenuItem<ThemeMode>(
              value: ThemeMode.light,

              checked: currentMode == ThemeMode.light,

              child: Text(
                translations.light,

                style: TextStyle(
                  color: currentMode == ThemeMode.light
                      ? colors.primary
                      : colors.onSurface,
                ),
              ),
            ),

            // DARK MODE
            CheckedPopupMenuItem<ThemeMode>(
              value: ThemeMode.dark,

              checked: currentMode == ThemeMode.dark,

              child: Text(
                translations.dark,

                style: TextStyle(
                  color: currentMode == ThemeMode.dark
                      ? colors.primary
                      : colors.onSurface,
                ),
              ),
            ),

            // SYSTEM MODE
            CheckedPopupMenuItem<ThemeMode>(
              value: ThemeMode.system,

              checked: currentMode == ThemeMode.system,

              child: Text(
                translations.system,

                style: TextStyle(
                  color: currentMode == ThemeMode.system
                      ? colors.primary
                      : colors.onSurface,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
