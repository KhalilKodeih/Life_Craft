import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../theme/theme_controller.dart';
import '../tasks/widgets/add_task_sheet.dart';
import 'widgets/home_quick_actions.dart';
import 'widgets/theme_switcher.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onNavigate,
    required this.themeController,
    this.userName,
  });

  final ValueChanged<int> onNavigate;
  final ThemeController themeController;
  final String? userName;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final translations = Translations.of(context);
    final currentHour = DateTime.now().hour;
    final String greeting;

    if (currentHour >= 5 && currentHour < 12) {
      greeting = translations.home.goodMorning;
    } else if (currentHour >= 12 && currentHour < 17) {
      greeting = translations.home.goodAfternoon;
    } else {
      greeting = translations.home.goodEvening;
    }

    final name = userName?.trim() ?? '';
    final greetingText = name.isEmpty ? '$greeting 👋' : '$greeting, $name 👋';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'LifeCraft',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PopupMenuButton<AppLocale>(
                      icon: const Icon(Icons.language),
                      tooltip: 'Language / اللغة',
                      initialValue: LocaleSettings.currentLocale,
                      onSelected: (locale) async {
                        await LocaleSettings.setLocale(locale);
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem<AppLocale>(
                          value: AppLocale.en,
                          child: Text('English'),
                        ),
                        PopupMenuItem<AppLocale>(
                          value: AppLocale.ar,
                          child: Text('العربية'),
                        ),
                      ],
                    ),
                    ThemeSwitcher(themeController: themeController),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              greetingText,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              translations.home.readyForToday,
              style: TextStyle(
                fontSize: 16,
                color: colors.brightness == Brightness.dark
                    ? colors.onSurfaceVariant
                    : Colors.black54,
              ),
            ),
            const SizedBox(height: 24),

            HomeQuickActions(
              onNavigate: onNavigate,
              onAddTask: () => _showAddTaskSheet(context),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddTaskSheet(BuildContext context) async {
    final savedTitle = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddTaskSheet(),
    );

    if (!context.mounted || savedTitle == null) return;

    final translations = Translations.of(context).tasks;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(translations.taskSaved(title: savedTitle))),
    );
  }
}
