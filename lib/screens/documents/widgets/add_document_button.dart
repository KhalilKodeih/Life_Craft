import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class AddDocumentButton extends StatelessWidget {
  const AddDocumentButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final t = Translations.of(context).documents;

    return FloatingActionButton.extended(
      heroTag: 'add_document_button',

      onPressed: onPressed,

      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,

      elevation: 3,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),

      icon: const Icon(Icons.add_rounded, size: 24),

      label: Text(
        t.addDocument,
        style: theme.textTheme.labelLarge?.copyWith(
          color: colors.onPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
