import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Center(
      child: Text(
        translations.navigation.calendar,
        style: const TextStyle(fontSize: 24),
      ),
    );
  }
}
