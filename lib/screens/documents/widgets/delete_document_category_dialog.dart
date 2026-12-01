import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

import '../models/document_category_model.dart';
import '../utils/document_category_localizer.dart';

class DeleteDocumentCategoryDialog extends StatelessWidget {
  const DeleteDocumentCategoryDialog({
    super.key,
    required this.category,
    required this.documentCount,
  });

  final DocumentCategory category;
  final int documentCount;

  // ==========================================
  // SHOW DELETE CONFIRMATION
  // ==========================================

  static Future<bool> show({
    required BuildContext context,
    required DocumentCategory category,
    required int documentCount,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,

      builder: (dialogContext) {
        return DeleteDocumentCategoryDialog(
          category: category,
          documentCount: documentCount,
        );
      },
    );

    return confirmed ?? false;
  }

  // ==========================================
  // DOCUMENT COUNT LABEL
  // ==========================================

  String _documentCountLabel(BuildContext context) {
    final t = Translations.of(context).documents.categoryManagement;

    return t.documentCount(count: documentCount);
  }

  // ==========================================
  // TRANSFER MESSAGE
  // ==========================================

  String _transferMessage(BuildContext context) {
    final t = Translations.of(context).documents.categoryManagement;

    if (documentCount == 0) {
      return t.filesPreserved;
    }

    return '${t.moveDocuments(count: documentCount)}\n'
        '${t.filesPreserved}';
  }

  // ==========================================
  // CATEGORY INFORMATION
  // ==========================================

  Widget _buildCategoryInformation(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(AppSpacing.md),

      decoration: BoxDecoration(
        color: semantic.inputSurface,

        borderRadius: BorderRadius.circular(AppRadii.md),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,

            decoration: BoxDecoration(
              color: semantic.primarySoft,

              borderRadius: BorderRadius.circular(AppRadii.md),
            ),

            child: Icon(Icons.folder_outlined, color: colors.primary),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  category.name,

                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  _documentCountLabel(context),

                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DOCUMENT TRANSFER INFORMATION
  // ==========================================

  Widget _buildTransferInformation(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    final otherCategory = DocumentCategoryLocalizer.localize(context, 'Other');

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(AppSpacing.md),

      decoration: BoxDecoration(
        color: semantic.primarySoft,

        borderRadius: BorderRadius.circular(AppRadii.md),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          if (documentCount > 0) ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.folder_outlined, color: colors.primary),

                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        category.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,

                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                  ),

                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.folder_outlined, color: colors.primary),

                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        otherCategory,

                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,

                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            const Divider(),

            const SizedBox(height: AppSpacing.sm),
          ],

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Icon(Icons.info_outline_rounded, color: colors.primary, size: 20),

              const SizedBox(width: AppSpacing.sm),

              Expanded(
                child: Text(
                  _transferMessage(context),

                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DELETION WARNING
  // ==========================================

  Widget _buildWarning(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final t = Translations.of(context).documents;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Icon(Icons.warning_amber_rounded, color: colors.error, size: 20),

        const SizedBox(width: AppSpacing.sm),

        Expanded(
          child: Text(
            t.dialogs.irreversibleAction,

            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.error,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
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

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: 48,
            height: 48,

            decoration: BoxDecoration(
              color: semantic.dangerSoft,

              borderRadius: BorderRadius.circular(AppRadii.lg),
            ),

            child: Icon(Icons.delete_outline_rounded, color: colors.error),
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            t.categoryManagement.deleteCategory,

            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      content: Column(
        mainAxisSize: MainAxisSize.min,

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            t.categoryManagement.deleteConfirmation(name: category.name),

            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          _buildCategoryInformation(context),

          const SizedBox(height: AppSpacing.md),

          _buildTransferInformation(context),

          const SizedBox(height: AppSpacing.lg),

          _buildWarning(context),
        ],
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(false);
          },

          child: Text(t.actions.cancel),
        ),

        FilledButton.icon(
          onPressed: () {
            Navigator.of(context).pop(true);
          },

          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),

          icon: const Icon(Icons.delete_outline_rounded, size: 20),

          label: Text(t.categoryManagement.deleteCategory),
        ),
      ],
    );
  }
}
