import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';
import '../utils/document_category_localizer.dart';

class DocumentCategorySelector extends StatelessWidget {
  const DocumentCategorySelector({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onAddCategory,
    this.enabled = true,
    this.errorText,
  });

  final List<String> categories;
  final String? selectedCategory;

  final ValueChanged<String> onCategorySelected;
  final VoidCallback onAddCategory;

  final bool enabled;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final t = Translations.of(context).documents;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SECTION TITLE
        Text(
          '${t.category} *',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // CATEGORY CHIPS
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            ...categories.map((category) {
              final isSelected = selectedCategory == category;

              return ChoiceChip(
                label: Text(
                  DocumentCategoryLocalizer.localize(context, category),
                ),

                selected: isSelected,

                showCheckmark: false,

                backgroundColor: semantic.inputSurface,

                selectedColor: colors.primary,

                labelStyle: theme.textTheme.labelMedium?.copyWith(
                  color: isSelected ? colors.onPrimary : colors.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),

                side: BorderSide(
                  color: isSelected ? colors.primary : colors.outlineVariant,
                ),

                onSelected: enabled
                    ? (_) => onCategorySelected(category)
                    : null,
              );
            }),

            // ADD CUSTOM CATEGORY
            ActionChip(
              avatar: Icon(Icons.add_rounded, size: 18, color: colors.primary),

              label: Text(t.categoryManagement.addCategory),

              backgroundColor: semantic.primarySoft,

              labelStyle: theme.textTheme.labelMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w600,
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),

              side: BorderSide(color: colors.primary),

              onPressed: enabled ? onAddCategory : null,
            ),
          ],
        ),

        // VALIDATION ERROR
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.sm),

          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
          ),
        ],
      ],
    );
  }
}
