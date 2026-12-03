import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'database/app_database.dart';
import 'i18n/strings.g.dart';
import 'navigation/main_navigation.dart';
import 'services/notification_service.dart';
import 'services/task_cleanup_service.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppDatabase.initialize();
  await LocaleSettings.setLocale(AppLocale.en);

  await NotificationService.instance.initialize();
  await NotificationService.instance.refresh();

  runApp(
    TranslationProvider(
      child: LifeCraftApp(themeController: ThemeController()),
    ),
  );
}

class LifeCraftApp extends StatefulWidget {
  const LifeCraftApp({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  State<LifeCraftApp> createState() => _LifeCraftAppState();
}

class _LifeCraftAppState extends State<LifeCraftApp>
    with WidgetsBindingObserver {
  late final TaskCleanupService _taskCleanupService;

  // Automatically remove expired completed tasks
  // on startup, resume, and local midnight.
  static const bool _automaticCleanupEnabled = true;

  @override
  void initState() {
    super.initState();

    _taskCleanupService = TaskCleanupService();
    WidgetsBinding.instance.addObserver(this);

    _runTaskCleanup();
    _startMidnightScheduling();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint('Application lifecycle changed: ${state.name}');

    if (state == AppLifecycleState.resumed) {
      _runTaskCleanup();
      NotificationService.instance.refresh();
      _startMidnightScheduling();
    } else {
      _taskCleanupService.stopMidnightScheduling();
    }
  }

  Future<void> _runTaskCleanup() async {
    if (!_automaticCleanupEnabled) {
      debugPrint('Automatic task cleanup is currently disabled.');
      return;
    }

    await _taskCleanupService.runCleanup();
  }

  void _startMidnightScheduling() {
    _taskCleanupService.startMidnightScheduling(onMidnight: _runTaskCleanup);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _taskCleanupService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.themeController,
      builder: (context, child) {
        return MaterialApp(
          locale: TranslationProvider.of(context).flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          debugShowCheckedModeBanner: false,
          title: 'LifeCraft',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: widget.themeController.themeMode,
          home: MainNavigation(themeController: widget.themeController),
        );
      },
    );
  }
}
