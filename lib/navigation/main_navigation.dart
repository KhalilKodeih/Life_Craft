import 'package:flutter/material.dart';

import '../screens/calendar/calendar_screen.dart';
import '../screens/documents/documents_screen.dart';
import '../screens/growth/growth_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/tasks/tasks_screen.dart';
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

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onNavigate: _selectTab, themeController: widget.themeController),
      const TasksPage(),
      const GrowthPage(),
      const CalendarPage(),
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
    setState(() {
      _selectedIndex = index;
    });
  }
}
