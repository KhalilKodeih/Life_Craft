import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

import '../models/document_category_model.dart';

class RenameDocumentCategoryDialog extends StatefulWidget {
  const RenameDocumentCategoryDialog({super.key, required this.category});

  final DocumentCategory category;

  // ==========================================
  // SHOW RENAME DIALOG
  // ==========================================

  static Future<String?> show({
    required BuildContext context,
    required DocumentCategory category,
  }) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,

      builder: (dialogContext) {
        return RenameDocumentCategoryDialog(category: category);
      },
    );
  }

  @override
  State<RenameDocumentCategoryDialog> createState() =>
      _RenameDocumentCategoryDialogState();
}

class _RenameDocumentCategoryDialogState
    extends State<RenameDocumentCategoryDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;

  // ==========================================
  // INITIALIZATION
  // ==========================================

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.category.name);

    _nameController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _nameController.text.length,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();

    super.dispose();
  }

  // ==========================================
  // VALIDATE CATEGORY NAME
  // ==========================================

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';

    if (name.isEmpty) {
      return 'Please enter a category name.';
    }

    if (name == widget.category.name) {
      return 'Please enter a different category name.';
    }

    return null;
  }

  // ==========================================
  // SUBMIT NEW CATEGORY NAME
  // ==========================================

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final newName = _nameController.text.trim();

    FocusScope.of(context).unfocus();

    Navigator.of(context).pop(newName);
  }

  // ==========================================
  // CURRENT CATEGORY
  // ==========================================

  Widget _buildCurrentCategory() {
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

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            'Current category',

            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          Row(
            children: [
              Icon(Icons.folder_outlined, color: colors.primary, size: 20),

              const SizedBox(width: AppSpacing.sm),

              Expanded(
                child: Text(
                  widget.category.name,

                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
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
  // INFORMATION MESSAGE
  // ==========================================

  Widget _buildInformationMessage() {
    final theme = Theme.of(context);

    final colors = theme.colorScheme;

    final semantic = AppSemanticColors.of(context);

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(AppSpacing.md),

      decoration: BoxDecoration(
        color: semantic.primarySoft,

        borderRadius: BorderRadius.circular(AppRadii.md),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.info_outline_rounded, color: colors.primary, size: 20),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Text(
              'All documents associated with this category '
              'will automatically receive the new category name.',

              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurface,
              ),
            ),
          ),
        ],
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
              color: semantic.primarySoft,

              borderRadius: BorderRadius.circular(AppRadii.lg),
            ),

            child: Icon(Icons.edit_outlined, color: colors.primary),
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            'Rename Category',

            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      content: Form(
        key: _formKey,

        child: Column(
          mainAxisSize: MainAxisSize.min,

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'Enter a new name for this category.',

              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            _buildCurrentCategory(),

            const SizedBox(height: AppSpacing.lg),

            TextFormField(
              controller: _nameController,

              autofocus: true,

              textCapitalization: TextCapitalization.words,

              textInputAction: TextInputAction.done,

              decoration: const InputDecoration(
                labelText: 'New category name',

                hintText: 'Enter new name',

                prefixIcon: Icon(Icons.folder_outlined),
              ),

              validator: _validateName,

              onFieldSubmitted: (_) => _submit(),
            ),

            const SizedBox(height: AppSpacing.lg),

            _buildInformationMessage(),
          ],
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },

          child: const Text('Cancel'),
        ),

        FilledButton.icon(
          onPressed: _submit,

          icon: const Icon(Icons.check_rounded, size: 20),

          label: const Text('Rename'),
        ),
      ],
    );
  }
}
