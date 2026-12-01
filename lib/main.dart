import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'database/app_database.dart';
import 'i18n/strings.g.dart';
import 'navigation/main_navigation.dart';
import 'services/task_cleanup_service.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppDatabase.initialize();

  await LocaleSettings.setLocale(AppLocale.en);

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

  // ==========================================
  // INITIALIZATION
  // ==========================================

  @override
  void initState() {
    super.initState();

    _taskCleanupService = TaskCleanupService();

    WidgetsBinding.instance.addObserver(this);

    // Check for expired completed tasks.
    _runTaskCleanup();

    // Schedule the next local midnight.
    _startMidnightScheduling();
  }

  // ==========================================
  // APPLICATION LIFECYCLE
  // ==========================================

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint('Application lifecycle changed: ${state.name}');

    if (state == AppLifecycleState.resumed) {
      // Check for tasks that expired while
      // the application was in the background.
      _runTaskCleanup();

      // Recalculate the next local midnight.
      _startMidnightScheduling();
    } else {
      // Stop scheduling while the application
      // is not active.
      _taskCleanupService.stopMidnightScheduling();
    }
  }

  // ==========================================
  // AUTOMATIC TASK CLEANUP
  // ==========================================

  Future<void> _runTaskCleanup() async {
    if (!_automaticCleanupEnabled) {
      debugPrint('Automatic task cleanup is currently disabled.');
      return;
    }

    await _taskCleanupService.runCleanup();
  }

  // ==========================================
  // MIDNIGHT SCHEDULING
  // ==========================================

  void _startMidnightScheduling() {
    _taskCleanupService.startMidnightScheduling(onMidnight: _runTaskCleanup);
  }

  // ==========================================
  // DISPOSAL
  // ==========================================

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    _taskCleanupService.dispose();

    super.dispose();
  }

  // ==========================================
  // BUILD APPLICATION
  // ==========================================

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
