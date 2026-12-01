import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class DocumentExpiryAlert extends StatelessWidget {
  const DocumentExpiryAlert({
    super.key,
    required this.expiredCount,
    required this.onViewPressed,
  });

  final int expiredCount;
  final VoidCallback onViewPressed;

  @override
  Widget build(BuildContext context) {
    // Hide the alert when no documents are expired.
    if (expiredCount <= 0) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final semantic = AppSemanticColors.of(context);
    final t = Translations.of(context).documents;

    final title = expiredCount == 1
        ? t.expiry.expiredDocumentAlert
        : t.expiry.expiredDocumentsAlert(count: expiredCount);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: semantic.dangerSurface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: semantic.danger.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          // WARNING ICON
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: semantic.dangerSoft,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: semantic.danger,
              size: 24,
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          // ALERT MESSAGE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: semantic.danger,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  t.expiry.alertDescription,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: semantic.danger,
                  ),
                ),
              ],
            ),
          ),

          // VIEW EXPIRED DOCUMENTS
          TextButton(
            onPressed: onViewPressed,
            style: TextButton.styleFrom(foregroundColor: semantic.danger),
            child: Text(
              t.actions.view,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
