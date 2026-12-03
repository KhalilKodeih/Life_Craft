import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../theme/app_theme.dart';
import 'models/document_model.dart';
import 'utils/document_category_localizer.dart';

class DocumentDetailsPage extends StatelessWidget {
  const DocumentDetailsPage({
    super.key,
    required this.document,
    required this.onView,
  });

  final Document document;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);
    final dates = MaterialLocalizations.of(context);
    final number = document.documentNumber?.trim();
    final issueDate = document.issueDate;
    final expiryDate = document.expiryDate;

    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          Text(document.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.md),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(t.category),
            subtitle: Text(
              DocumentCategoryLocalizer.localize(context, document.category),
            ),
          ),
          if (number != null && number.isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(t.documentNumber),
              subtitle: Text(number),
            ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(t.expiry.issueDate),
            subtitle: Text(
              issueDate == null ? '—' : dates.formatFullDate(issueDate),
            ),
          ),
          if (expiryDate != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(t.expiry.expiryDate),
              subtitle: Text(dates.formatFullDate(expiryDate)),
            ),
          const SizedBox(height: AppSpacing.lg),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.icon(
              onPressed: onView,
              icon: const Icon(Icons.visibility_outlined),
              label: Text(t.viewDocument),
            ),
          ),
        ],
      ),
    );
  }
}
