import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';

class GrowthPage extends StatelessWidget {
  const GrowthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Center(
      child: Text(
        translations.navigation.growth,
        style: const TextStyle(fontSize: 24),
      ),
    );
  }
}
