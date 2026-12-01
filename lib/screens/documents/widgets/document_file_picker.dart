import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../theme/app_theme.dart';
import '../../../services/document_storage_service.dart';
import '../../../i18n/strings.g.dart';

class DocumentFilePicker extends StatelessWidget {
  const DocumentFilePicker({
    super.key,
    required this.selectedFile,
    required this.onBrowse,
    required this.onCapture,
    required this.onRemove,
    this.isLoading = false,
    this.enabled = true,
    this.errorText,
  });

  final StoredDocumentFile? selectedFile;
  final VoidCallback onBrowse;
  final VoidCallback onCapture;
  final VoidCallback onRemove;
  final bool isLoading;
  final bool enabled;
  final String? errorText;

  bool get _canInteract => enabled && !isLoading;

  String _formatFileSize(BuildContext context, int bytes) {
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
    return '${decimalFormat.format(bytes / (1024 * 1024))} ${t.megabytes}';
  }

  IconData _getFileIcon(String fileType) {
    switch (fileType.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf_outlined;
      case 'jpg':
      case 'jpeg':
      case 'png':
        return Icons.image_outlined;
      default:
        return Icons.insert_drive_file_outlined;
    }
  }

  Widget _buildEmptyPicker(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final t = Translations.of(context).documents.filePicker;
    final size = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).format(DocumentStorageService.maxFileSize ~/ (1024 * 1024));
    return Column(
      children: [
        Icon(Icons.cloud_upload_outlined, size: 42, color: colors.primary),
        const SizedBox(height: AppSpacing.md),
        Text(
          t.uploadFile,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${t.supportedFormats} · ${t.maximumSize(size: size)}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSelectedFile(BuildContext context, StoredDocumentFile file) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final t = Translations.of(context).documents.filePicker;
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: semantic.primarySoft,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          child: Icon(
            _getFileIcon(file.fileType),
            color: colors.primary,
            size: 28,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                file.fileName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${file.fileType.toUpperCase()} · ${_formatFileSize(context, file.fileSize)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 16,
                    color: semantic.success,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      t.fileSelected,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: semantic.success,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: _canInteract ? onRemove : null,
          tooltip: t.removeFile,
          icon: Icon(
            Icons.close_rounded,
            color: _canInteract ? colors.error : colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    final theme = Theme.of(context);
    final t = Translations.of(context).documents.filePicker;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Column(
        children: [
          const SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(t.loading, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final t = Translations.of(context).documents.filePicker;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${t.title} *',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: semantic.inputSurface,
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(
              color: errorText != null ? colors.error : colors.outlineVariant,
            ),
          ),
          child: Column(
            children: [
              if (isLoading)
                _buildLoadingState(context)
              else if (selectedFile != null)
                _buildSelectedFile(context, selectedFile!)
              else
                _buildEmptyPicker(context),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  OutlinedButton.icon(
                    onPressed: _canInteract ? onBrowse : null,
                    icon: const Icon(Icons.folder_open_rounded, size: 20),
                    label: Text(
                      selectedFile == null ? t.browseFiles : t.replaceFile,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _canInteract ? onCapture : null,
                    icon: const Icon(Icons.camera_alt_outlined, size: 20),
                    label: Text(t.capturePhoto),
                  ),
                ],
              ),
            ],
          ),
        ),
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
