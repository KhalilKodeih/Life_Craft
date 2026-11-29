import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'database/app_database.dart';
import 'i18n/strings.g.dart';
import 'navigation/main_navigation.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'database/database_test.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the local database.
  await AppDatabase.initialize();

  // Temporarily test database operations.
  await DatabaseTest.run();

  // Set the default application language.
  await LocaleSettings.setLocale(AppLocale.en);

  runApp(
    TranslationProvider(
      child: LifeCraftApp(themeController: ThemeController()),
    ),
  );
}

class LifeCraftApp extends StatelessWidget {
  const LifeCraftApp({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, child) => MaterialApp(
        locale: TranslationProvider.of(context).flutterLocale,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        debugShowCheckedModeBanner: false,
        title: 'LifeCraft',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeController.themeMode,
        home: MainNavigation(themeController: themeController),
      ),
    );
  }
}
