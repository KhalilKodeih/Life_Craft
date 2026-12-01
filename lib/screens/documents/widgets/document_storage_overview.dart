import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class DocumentStorageOverview extends StatelessWidget {
  const DocumentStorageOverview({
    super.key,
    required this.documentCount,
    required this.totalStorageBytes,
  });

  final int documentCount;
  final int totalStorageBytes;

  // ==========================================
  // FORMAT STORAGE SIZE
  // ==========================================

  String _formatStorageSize(BuildContext context, int bytes) {
    final t = Translations.of(context).documents.storage;
    final locale = Localizations.localeOf(context).toString();

    final integerFormat = NumberFormat.decimalPattern(locale);
    final decimalFormat = NumberFormat('0.0', locale);

    if (bytes < 1024) {
      return '${integerFormat.format(bytes)} ${t.bytes}';
    }

    if (bytes < 1024 * 1024) {
      return '${decimalFormat.format(bytes / 1024)} ${t.kilobytes}';
    }

    if (bytes < 1024 * 1024 * 1024) {
      return '${decimalFormat.format(bytes / (1024 * 1024))} ${t.megabytes}';
    }

    return '${decimalFormat.format(bytes / (1024 * 1024 * 1024))} ${t.gigabytes}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final t = Translations.of(context).documents;

    final locale = Localizations.localeOf(context).toString();
    final numberFormat = NumberFormat.decimalPattern(locale);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.onPrimary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(
                  Icons.folder_rounded,
                  color: colors.onPrimary,
                  size: 26,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.storage.vaultTitle,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    Text(
                      t.storage.vaultDescription,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onPrimary.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xl),

          // STORAGE STATISTICS
          Row(
            children: [
              Expanded(
                child: _StorageStat(
                  icon: Icons.description_outlined,
                  value: numberFormat.format(documentCount),
                  label: t.title,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: _StorageStat(
                  icon: Icons.storage_rounded,
                  value: _formatStorageSize(context, totalStorageBytes),
                  label: t.storage.localStorage,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // OFFLINE AVAILABILITY
          Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: colors.onPrimary,
                size: 16,
              ),

              const SizedBox(width: AppSpacing.sm),

              Expanded(
                child: Text(
                  t.storage.offlineStatus,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==========================================
// REUSABLE STORAGE STATISTIC
// ==========================================

class _StorageStat extends StatelessWidget {
  const _StorageStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.onPrimary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.onPrimary, size: 20),

          const SizedBox(height: AppSpacing.sm),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onPrimary.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
