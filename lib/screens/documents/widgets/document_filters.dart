import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

enum DocumentFilter { all, valid, expiring, expired }

class DocumentFilters extends StatelessWidget {
  const DocumentFilters({
    super.key,
    required this.selectedFilter,
    required this.totalCount,
    required this.validCount,
    required this.expiringCount,
    required this.expiredCount,
    required this.onFilterChanged,
  });

  final DocumentFilter selectedFilter;

  final int totalCount;
  final int validCount;
  final int expiringCount;
  final int expiredCount;

  final ValueChanged<DocumentFilter> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final t = Translations.of(context).documents.filters;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ALL DOCUMENTS
        Expanded(
          child: _DocumentFilterCard(
            label: t.all,
            count: totalCount,
            icon: Icons.folder_outlined,
            color: colors.primary,
            selected: selectedFilter == DocumentFilter.all,
            onTap: () {
              onFilterChanged(DocumentFilter.all);
            },
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // VALID DOCUMENTS
        Expanded(
          child: _DocumentFilterCard(
            label: t.valid,
            count: validCount,
            icon: Icons.check_circle_outline_rounded,
            color: semantic.success,
            selected: selectedFilter == DocumentFilter.valid,
            onTap: () {
              onFilterChanged(DocumentFilter.valid);
            },
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // EXPIRING DOCUMENTS
        Expanded(
          child: _DocumentFilterCard(
            label: t.expiring,
            count: expiringCount,
            icon: Icons.schedule_rounded,
            color: semantic.warning,
            selected: selectedFilter == DocumentFilter.expiring,
            onTap: () {
              onFilterChanged(DocumentFilter.expiring);
            },
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        // EXPIRED DOCUMENTS
        Expanded(
          child: _DocumentFilterCard(
            label: t.expired,
            count: expiredCount,
            icon: Icons.error_outline_rounded,
            color: semantic.danger,
            selected: selectedFilter == DocumentFilter.expired,
            onTap: () {
              onFilterChanged(DocumentFilter.expired);
            },
          ),
        ),
      ],
    );
  }
}

// ==========================================
// REUSABLE FILTER CARD
// ==========================================

class _DocumentFilterCard extends StatelessWidget {
  const _DocumentFilterCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final locale = Localizations.localeOf(context).toString();
    final numberFormat = NumberFormat.decimalPattern(locale);

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? color.withValues(alpha: 0.10) : colors.surface,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          side: BorderSide(
            color: selected ? color : colors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),

        clipBehavior: Clip.antiAlias,

        child: InkWell(
          onTap: onTap,

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.md,
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 22),

                const SizedBox(height: AppSpacing.sm),

                Text(
                  numberFormat.format(count),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: selected ? color : colors.onSurfaceVariant,
                    fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
