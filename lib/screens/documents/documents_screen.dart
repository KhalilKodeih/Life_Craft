import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';

class DocumentsPage extends StatelessWidget {
  const DocumentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Center(
      child: Text(
        translations.navigation.documents,
        style: const TextStyle(fontSize: 24),
      ),
    );
  }
}
