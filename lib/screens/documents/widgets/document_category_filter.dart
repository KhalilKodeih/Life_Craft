import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';
import '../utils/document_category_localizer.dart';

class DocumentCategoryFilter extends StatelessWidget {
  const DocumentCategoryFilter({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.onManagePressed,
    this.enabled = true,
  });

  final List<String> categories;

  // Null represents All Categories.
  final String? selectedCategory;

  final ValueChanged<String?> onCategoryChanged;

  final VoidCallback onManagePressed;

  final bool enabled;

  // ==========================================
  // CATEGORY FILTER CHIP
  // ==========================================

  Widget _buildCategoryChip(
    BuildContext context, {
    required String label,
    required String? category,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    final isSelected = selectedCategory == category;

    return ChoiceChip(
      label: Text(label),

      selected: isSelected,

      showCheckmark: true,

      checkmarkColor: colors.onPrimary,

      onSelected: enabled
          ? (selected) {
              onCategoryChanged(selected ? category : null);
            }
          : null,

      backgroundColor: semantic.inputSurface,

      selectedColor: colors.primary,

      disabledColor: colors.surfaceContainerHighest,

      labelStyle: theme.textTheme.labelMedium?.copyWith(
        color: !enabled
            ? colors.onSurfaceVariant
            : isSelected
            ? colors.onPrimary
            : colors.onSurfaceVariant,

        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
      ),

      side: BorderSide(
        color: isSelected ? colors.primary : colors.outlineVariant,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),

      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
    );
  }

  // ==========================================
  // MAIN CATEGORY FILTER
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = Translations.of(context).documents;

    final uniqueCategories = categories
        .where((category) => category.trim().isNotEmpty)
        .toSet()
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        // ================================
        // HEADER
        // ================================

        Row(
          children: [
            Expanded(
              child: Text(
                t.filters.categories,

                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            TextButton.icon(
              onPressed: enabled ? onManagePressed : null,

              icon: const Icon(Icons.tune_rounded, size: 18),

              label: Text(t.actions.manage),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xs),

        // ================================
        // SCROLLABLE CATEGORY CHIPS
        // ================================
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,

          child: Row(
            children: [
              // All Categories
              _buildCategoryChip(
                context,
                label: t.filters.allCategories,
                category: null,
              ),

              // Default and custom categories
              for (final category in uniqueCategories) ...[
                const SizedBox(width: AppSpacing.sm),

                _buildCategoryChip(
                  context,
                  label: DocumentCategoryLocalizer.localize(context, category),
                  category: category,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
