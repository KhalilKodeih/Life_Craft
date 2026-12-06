import 'dart:async';

import 'package:flutter/material.dart';

import '../screens/documents/documents_screen.dart';
import '../screens/growth/growth_screen.dart';
import '../screens/growth/models/growth_data.dart';
import '../screens/home/home_screen.dart';
import '../screens/tasks/tasks_screen.dart';
import '../services/notification_service.dart';
import '../theme/theme_controller.dart';
import 'app_bottom_navigation_bar.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final _tasksPageKey = GlobalKey<TasksPageState>();
  final _growthPageKey = GlobalKey<GrowthPageState>();
  bool _navigationReady = false;
  String? _pendingNotificationPayload;

  @override
  void initState() {
    super.initState();
    NotificationService.instance.setNotificationTapHandler(
      _receiveNotificationTap,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _navigationReady = true;
      final payload = _pendingNotificationPayload;
      _pendingNotificationPayload = null;
      if (payload != null) _handleNotificationPayload(payload);
    });
  }

  @override
  void dispose() {
    NotificationService.instance.setNotificationTapHandler(null);
    super.dispose();
  }

  void _receiveNotificationTap(String payload) {
    if (!_navigationReady) {
      _pendingNotificationPayload = payload;
      return;
    }
    _handleNotificationPayload(payload);
  }

  void _handleNotificationPayload(String payload) {
    const prefix = 'lifecraft-reminder:';
    if (!payload.startsWith(prefix)) return;
    final key = payload.substring(prefix.length).split('|').first;
    final parts = key.split(':');

    if (parts.length == 2 && parts.first == 'task') {
      _handleReminderKey(key);
      return;
    }
    if (parts.length != 4 || parts[0] != 'growth' || parts[3].isEmpty) {
      return;
    }

    final itemType = parts[1];
    if (itemType == 'habit') {
      _openGrowthItem(parts[2], null);
    } else {
      final type = GrowthTargetType.values.where(
        (value) => value.name == itemType,
      );
      if (type.isNotEmpty) _openGrowthItem(parts[2], type.first);
    }
  }

  void _handleReminderKey(String key) {
    final parts = key.split(':');
    if (parts.length == 2 && parts[0] == 'task') {
      _openTask(parts[1]);
    }
  }

  void _openTask(String id) {
    _selectTab(1);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final page = _tasksPageKey.currentState;
      if (page == null) {
        debugPrint('Task reminder navigation was not ready for $id.');
        return;
      }
      unawaited(page.openReminderTask(id));
    });
  }

  void _openGrowthItem(String id, GrowthTargetType? type) {
    _selectTab(2);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final page = _growthPageKey.currentState;
      if (page == null) {
        debugPrint('Growth reminder navigation was not ready for $id.');
        return;
      }
      unawaited(page.openReminderItem(id, type));
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        onNavigate: _selectTab,
        onOpenTaskId: (id) => _handleReminderKey('task:$id'),
        themeController: widget.themeController,
      ),
      TasksPage(key: _tasksPageKey),
      GrowthPage(key: _growthPageKey),
      const DocumentsPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: AppBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
      ),
    );
  }

  void _selectTab(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
    });
  }
}
