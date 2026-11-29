import 'package:flutter/material.dart';

import '../../../theme/theme_controller.dart';

class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key, required this.themeController});

  final ThemeController themeController;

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
        return PopupMenuButton<ThemeMode>(
          tooltip: 'Change theme',

          initialValue: themeController.themeMode,

          icon: Icon(
            _getThemeIcon(themeController.themeMode),
            color: Theme.of(context).colorScheme.onSurface,
          ),

          onSelected: themeController.setThemeMode,

          itemBuilder: (context) => [
            CheckedPopupMenuItem(
              value: ThemeMode.light,
              checked: themeController.themeMode == ThemeMode.light,
              child: const Text('Light'),
            ),

            CheckedPopupMenuItem(
              value: ThemeMode.dark,
              checked: themeController.themeMode == ThemeMode.dark,
              child: const Text('Dark'),
            ),

            CheckedPopupMenuItem(
              value: ThemeMode.system,
              checked: themeController.themeMode == ThemeMode.system,
              child: const Text('System'),
            ),
          ],
        );
      },
    );
  }
}
