import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

import '../models/document_model.dart';

// ==========================================
// RENEWAL DECISIONS
// ==========================================

enum DocumentRenewalAction { replace, keepBoth, cancel }

// ==========================================
// RENEWAL CONFIRMATION DIALOG
// ==========================================

class DocumentRenewalDialog extends StatelessWidget {
  const DocumentRenewalDialog({super.key, required this.document});

  final Document document;

  // ==========================================
  // SHOW DIALOG
  // ==========================================

  static Future<DocumentRenewalAction> show({
    required BuildContext context,
    required Document document,
  }) async {
    final result = await showDialog<DocumentRenewalAction>(
      context: context,

      barrierDismissible: false,

      builder: (context) {
        return DocumentRenewalDialog(document: document);
      },
    );

    return result ?? DocumentRenewalAction.cancel;
  }

  // ==========================================
  // RENEWAL OPTION
  // ==========================================

  Widget _buildOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required DocumentRenewalAction action,
    bool recommended = false,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    final t = Translations.of(context).documents.renewal;

    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Material(
      color: recommended ? semantic.primarySoft : semantic.inputSurface,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.lg),

        side: BorderSide(
          color: recommended ? colors.primary : colors.outlineVariant,
        ),
      ),

      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: () {
          Navigator.of(context).pop(action);
        },

        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Icon(icon, color: colors.primary, size: 24),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      title,

                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    if (recommended) ...[
                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        t.recommended,

                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],

                    const SizedBox(height: AppSpacing.sm),

                    Text(
                      description,

                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppSpacing.sm),

              Icon(
                isRtl
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // MAIN DIALOG
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    final t = Translations.of(context).documents;

    return AlertDialog(
      scrollable: true,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.sheet),
      ),

      // ======================================
      // HEADER ICON
      // ======================================
      icon: Center(
        child: Container(
          width: 56,
          height: 56,

          decoration: BoxDecoration(
            color: semantic.primarySoft,
            shape: BoxShape.circle,
          ),

          child: Icon(Icons.autorenew_rounded, color: colors.primary, size: 30),
        ),
      ),

      title: Text(t.renewDocument, textAlign: TextAlign.center),

      // ======================================
      // DIALOG CONTENT
      // ======================================
      content: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Text(
            t.renewal.description,

            textAlign: TextAlign.center,

            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ==================================
          // PREVIOUS DOCUMENT INFORMATION
          // ==================================
          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(AppSpacing.md),

            decoration: BoxDecoration(
              color: semantic.inputSurface,

              borderRadius: BorderRadius.circular(AppRadii.md),

              border: Border.all(color: colors.outlineVariant),
            ),

            child: Row(
              children: [
                Icon(
                  Icons.description_outlined,
                  color: colors.primary,
                  size: 24,
                ),

                const SizedBox(width: AppSpacing.md),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        t.renewal.previousDocument,

                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        document.title,

                        maxLines: 2,

                        overflow: TextOverflow.ellipsis,

                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // ==================================
          // REPLACE PREVIOUS DOCUMENT
          // ==================================
          _buildOption(
            context: context,

            icon: Icons.autorenew_rounded,

            title: t.renewal.replacePrevious,

            description: t.renewal.replaceDescription,

            action: DocumentRenewalAction.replace,

            recommended: true,
          ),

          const SizedBox(height: AppSpacing.md),

          // ==================================
          // KEEP BOTH DOCUMENTS
          // ==================================
          _buildOption(
            context: context,

            icon: Icons.file_copy_outlined,

            title: t.renewal.keepBoth,

            description: t.renewal.keepBothDescription,

            action: DocumentRenewalAction.keepBoth,
          ),

          const SizedBox(height: AppSpacing.lg),

          // ==================================
          // SAFETY INFORMATION
          // ==================================
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Icon(
                Icons.info_outline_rounded,
                color: colors.onSurfaceVariant,
                size: 18,
              ),

              const SizedBox(width: AppSpacing.sm),

              Expanded(
                child: Text(
                  t.renewal.safetyMessage,

                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      // ======================================
      // CANCEL ACTION
      // ======================================
      actionsAlignment: MainAxisAlignment.center,

      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(DocumentRenewalAction.cancel);
          },

          child: Text(t.actions.cancel),
        ),
      ],
    );
  }
}
