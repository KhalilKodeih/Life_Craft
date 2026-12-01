import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../../../theme/app_theme.dart';
import '../models/document_model.dart';
import '../../../i18n/strings.g.dart';
import '../utils/document_category_localizer.dart';

enum DocumentCardAction { edit, delete, renew }

class DocumentCard extends StatelessWidget {
  const DocumentCard({
    super.key,
    required this.document,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
    required this.onRenew,
  });

  final Document document;

  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onRenew;

  // ==========================================
  // CATEGORY ICON
  // ==========================================

  IconData _getCategoryIcon() {
    switch (document.category.trim().toLowerCase()) {
      case 'personal':
        return Icons.person_outline_rounded;

      case 'health':
        return Icons.medical_services_outlined;

      case 'identity':
        return Icons.badge_outlined;

      case 'vehicle':
        return Icons.directions_car_outlined;

      case 'education':
        return Icons.school_outlined;

      case 'employment':
        return Icons.work_outline_rounded;

      case 'financial':
        return Icons.account_balance_wallet_outlined;

      case 'legal':
        return Icons.gavel_rounded;

      case 'other':
      default:
        return Icons.folder_outlined;
    }
  }

  // ==========================================
  // STATUS COLOR
  // ==========================================

  Color _getStatusColor(BuildContext context) {
    final semantic = AppSemanticColors.of(context);
    final colors = Theme.of(context).colorScheme;

    switch (document.status) {
      case DocumentStatus.valid:
        return semantic.success;

      case DocumentStatus.expiring:
        return semantic.warning;

      case DocumentStatus.expired:
        return semantic.danger;

      case DocumentStatus.noExpiry:
        return colors.onSurfaceVariant;
    }
  }

  // ==========================================
  // STATUS BACKGROUND
  // ==========================================

  Color _getStatusBackground(BuildContext context) {
    final semantic = AppSemanticColors.of(context);
    final colors = Theme.of(context).colorScheme;

    switch (document.status) {
      case DocumentStatus.valid:
        return semantic.successSoft;

      case DocumentStatus.expiring:
        return semantic.warningSoft;

      case DocumentStatus.expired:
        return semantic.dangerSoft;

      case DocumentStatus.noExpiry:
        return colors.surfaceContainerHighest;
    }
  }

  // ==========================================
  // STATUS ICON
  // ==========================================

  IconData _getStatusIcon() {
    switch (document.status) {
      case DocumentStatus.valid:
        return Icons.check_circle_outline_rounded;

      case DocumentStatus.expiring:
        return Icons.schedule_rounded;

      case DocumentStatus.expired:
        return Icons.error_outline_rounded;

      case DocumentStatus.noExpiry:
        return Icons.all_inclusive_rounded;
    }
  }

  // ==========================================
  // EXPIRY MESSAGE
  // ==========================================

  String _getExpiryMessage(BuildContext context) {
    final t = Translations.of(context).documents.expiry;
    final days = document.daysUntilExpiry;

    if (days == null) {
      return t.noExpiryDate;
    }

    if (days < 0) {
      final expiredDays = days.abs();

      return expiredDays == 1
          ? t.expiredYesterday
          : t.expiredDaysAgo(days: expiredDays);
    }

    if (days == 0) {
      return t.expiresToday;
    }

    if (days == 1) {
      return t.expiresTomorrow;
    }

    return t.expiresInDays(days: days);
  }

  // ==========================================
  // FORMAT FILE SIZE
  // ==========================================

  String _formatFileSize(BuildContext context) {
    final t = Translations.of(context).documents.storage;
    final locale = Localizations.localeOf(context).toString();
    final integerFormat = NumberFormat.decimalPattern(locale);
    final decimalFormat = NumberFormat('0.0', locale);
    final bytes = document.fileSize;

    if (bytes < 1024) {
      return '${integerFormat.format(bytes)} ${t.bytes}';
    }

    if (bytes < 1024 * 1024) {
      return '${decimalFormat.format(bytes / 1024)} ${t.kilobytes}';
    }

    return '${decimalFormat.format(document.fileSizeInMB)} ${t.megabytes}';
  }

  // ==========================================
  // HANDLE MENU ACTIONS
  // ==========================================

  void _handleAction(DocumentCardAction action) {
    switch (action) {
      case DocumentCardAction.edit:
        onEdit();
        break;

      case DocumentCardAction.delete:
        onDelete();
        break;

      case DocumentCardAction.renew:
        onRenew();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    final t = Translations.of(context).documents;
    final statusColor = _getStatusColor(context);
    final statusBackground = _getStatusBackground(context);

    final maskedNumber = document.maskedDocumentNumber;
    final expiryDate = document.expiryDate;

    final dateFormatter = DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: colors.outlineVariant),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==================================
          // DOCUMENT HEADER
          // ==================================

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: semantic.primarySoft,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(
                  _getCategoryIcon(),
                  color: colors.primary,
                  size: 26,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    Text(
                      DocumentCategoryLocalizer.localize(
                        context,
                        document.category,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    if (maskedNumber != null) ...[
                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        maskedNumber,
                        textDirection: TextDirection.ltr,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // DOCUMENT ACTIONS MENU
              PopupMenuButton<DocumentCardAction>(
                tooltip: MaterialLocalizations.of(context).showMenuTooltip,
                onSelected: _handleAction,
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: colors.onSurfaceVariant,
                ),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: DocumentCardAction.edit,
                    child: Row(
                      children: [
                        const Icon(Icons.edit_outlined),
                        const SizedBox(width: AppSpacing.md),
                        Text(t.actions.edit),
                      ],
                    ),
                  ),

                  if (document.hasExpiry)
                    PopupMenuItem(
                      value: DocumentCardAction.renew,
                      child: Row(
                        children: [
                          const Icon(Icons.refresh_rounded),
                          const SizedBox(width: AppSpacing.md),
                          Text(t.actions.renew),
                        ],
                      ),
                    ),

                  PopupMenuItem(
                    value: DocumentCardAction.delete,
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          color: semantic.danger,
                        ),

                        const SizedBox(width: AppSpacing.md),

                        Text(
                          t.actions.delete,
                          style: TextStyle(color: semantic.danger),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          // ==================================
          // EXPIRY STATUS
          // ==================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: statusBackground,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Row(
              children: [
                Icon(_getStatusIcon(), color: statusColor, size: 22),

                const SizedBox(width: AppSpacing.sm),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getExpiryMessage(context),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      if (expiryDate != null) ...[
                        const SizedBox(height: AppSpacing.xs),

                        Text(
                          '${t.expiry.expiryDate}: ${dateFormatter.format(expiryDate)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: statusColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                if (document.hasActiveReminders)
                  Tooltip(
                    message: t.reminders.notificationPending,
                    child: Icon(
                      Icons.notifications_active_outlined,
                      color: statusColor,
                      size: 18,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          Divider(color: colors.outlineVariant),

          // ==================================
          // FILE INFORMATION AND ACTIONS
          // ==================================
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    document.fileType.toLowerCase() == 'pdf'
                        ? Icons.picture_as_pdf_outlined
                        : Icons.image_outlined,
                    color: colors.onSurfaceVariant,
                    size: 18,
                  ),

                  const SizedBox(width: AppSpacing.xs),

                  Text(
                    '${document.fileType.toUpperCase()} · ${_formatFileSize(context)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton.icon(
                    onPressed: onView,
                    icon: const Icon(Icons.visibility_outlined, size: 18),
                    label: Text(t.actions.view),
                  ),

                  if (document.hasExpiry)
                    TextButton.icon(
                      onPressed: onRenew,
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: Text(t.actions.renew),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
