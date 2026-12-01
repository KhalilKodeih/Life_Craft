import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../i18n/strings.g.dart';

import '../../../theme/app_theme.dart';
import '../../../database/repositories/document_repository.dart';
import '../../../database/repositories/document_category_repository.dart';

import '../models/document_model.dart';
import '../utils/document_error_localizer.dart';

import 'document_category_selector.dart';
import 'document_date_field.dart';

class EditDocumentSheet extends StatefulWidget {
  const EditDocumentSheet({super.key, required this.document});

  final Document document;

  @override
  State<EditDocumentSheet> createState() => _EditDocumentSheetState();
}

class _EditDocumentSheetState extends State<EditDocumentSheet> {
  final _formKey = GlobalKey<FormState>();

  final _repository = DocumentRepository();

  final _categoryRepository = DocumentCategoryRepository();

  late final TextEditingController _titleController;
  late final TextEditingController _numberController;

  late List<String> _categories;
  late String _selectedCategory;

  DateTime? _issueDate;
  DateTime? _expiryDate;

  late bool _hasExpiry;
  late bool _reminderEnabled;

  bool _isSaving = false;
  bool _isManagingCategory = false;

  String Function(Translations)? _expiryError;
  String Function(Translations)? _operationError;

  bool get _isBusy => _isSaving || _isManagingCategory;

  // ==========================================
  // INITIALIZE EXISTING DOCUMENT
  // ==========================================

  @override
  void initState() {
    super.initState();

    final document = widget.document;

    _titleController = TextEditingController(text: document.title);

    _numberController = TextEditingController(
      text: document.documentNumber ?? '',
    );

    _selectedCategory = document.category;

    _categories = {
      ...DocumentCategoryRepository.defaultCategories,
      document.category,
    }.toList();

    _issueDate = document.issueDate == null
        ? null
        : DateUtils.dateOnly(document.issueDate!);

    _expiryDate = document.expiryDate == null
        ? null
        : DateUtils.dateOnly(document.expiryDate!);

    _hasExpiry = document.hasExpiry;

    _reminderEnabled = document.reminderEnabled;

    _loadCategories();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _numberController.dispose();

    super.dispose();
  }

  // ==========================================
  // LOAD CUSTOM CATEGORIES
  // ==========================================

  Future<void> _loadCategories() async {
    try {
      final customCategories = await _categoryRepository.getAllCategories();

      if (!mounted) return;

      setState(() {
        _categories = {
          ...DocumentCategoryRepository.defaultCategories,
          ...customCategories.map((category) => category.name),
          _selectedCategory,
        }.toList();
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.categoryManagement.loadError,
        );
      });
    }
  }

  // ==========================================
  // ADD CUSTOM CATEGORY
  // ==========================================

  Future<void> _addCategory() async {
    if (_isBusy) return;

    setState(() {
      _isManagingCategory = true;
      _operationError = null;
    });

    String categoryName = '';

    try {
      final name = await showDialog<String>(
        context: context,

        builder: (dialogContext) {
          final t = Translations.of(dialogContext).documents;
          return AlertDialog(
            title: Text(t.categoryManagement.addCategory),

            content: TextFormField(
              autofocus: true,

              textCapitalization: TextCapitalization.words,

              decoration: InputDecoration(
                labelText: t.categoryManagement.categoryName,
                hintText: t.categoryManagement.categoryNameHint,
              ),

              onChanged: (value) {
                categoryName = value.trim();
              },

              onFieldSubmitted: (_) {
                if (categoryName.isNotEmpty) {
                  Navigator.pop(dialogContext, categoryName);
                }
              },
            ),

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },

                child: Text(t.actions.cancel),
              ),

              FilledButton(
                onPressed: () {
                  if (categoryName.isEmpty) return;

                  Navigator.pop(dialogContext, categoryName);
                },

                child: Text(t.actions.add),
              ),
            ],
          );
        },
      );

      if (name == null || !mounted) return;

      await _categoryRepository.createCategory(name);

      if (!mounted) return;

      setState(() {
        if (!_categories.contains(name)) {
          _categories.add(name);
        }

        _selectedCategory = name;
      });

      await _loadCategories();
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.categoryManagement.createError,
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isManagingCategory = false;
        });
      }
    }
  }

  // ==========================================
  // VALIDATE FORM
  // ==========================================

  bool _validateForm() {
    final textFieldsValid = _formKey.currentState?.validate() ?? false;

    String Function(Translations)? expiryError;

    if (_hasExpiry) {
      if (_expiryDate == null) {
        expiryError = (t) => t.documents.validation.expiryDateRequired;
      } else if (_issueDate != null && _expiryDate!.isBefore(_issueDate!)) {
        expiryError = (t) => t.documents.validation.invalidExpiryDate;
      }
    }

    setState(() {
      _expiryError = expiryError;
      _operationError = null;
    });

    return textFieldsValid && expiryError == null;
  }

  // ==========================================
  // UPDATE DOCUMENT
  // ==========================================

  Future<void> _saveChanges() async {
    if (_isBusy) return;

    FocusScope.of(context).unfocus();

    if (!_validateForm()) return;

    setState(() {
      _isSaving = true;
    });

    final original = widget.document;

    final documentNumber = _numberController.text.trim();

    final updatedDocument = Document(
      // Preserve original identity.
      id: original.id,

      // Updated metadata.
      title: _titleController.text.trim(),
      category: _selectedCategory,

      // Preserve original file information.
      filePath: original.filePath,
      fileName: original.fileName,
      fileType: original.fileType,
      fileSize: original.fileSize,

      documentNumber: documentNumber.isEmpty ? null : documentNumber,

      issueDate: _issueDate,

      expiryDate: _hasExpiry ? _expiryDate : null,

      reminderEnabled: _hasExpiry && _reminderEnabled,

      // Preserve creation date.
      createdAt: original.createdAt,

      // Update modification date.
      updatedAt: DateTime.now(),
    );

    try {
      await _repository.updateDocumentDetails(updatedDocument);

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;

        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.errors.updateUncertain,
        );
      });
    }
  }

  // ==========================================
  // FORMAT FILE SIZE
  // ==========================================

  String _formatFileSize(int bytes) {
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

  // ==========================================
  // READ-ONLY DOCUMENT FILE
  // ==========================================

  Widget _buildOriginalFile() {
    final t = Translations.of(context).documents.filePicker;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    final document = widget.document;

    final isPdf = document.fileType.toLowerCase() == 'pdf';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          t.title,

          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        Container(
          width: double.infinity,

          padding: const EdgeInsets.all(AppSpacing.md),

          decoration: BoxDecoration(
            color: semantic.inputSurface,

            borderRadius: BorderRadius.circular(AppRadii.input),

            border: Border.all(color: colors.outlineVariant),
          ),

          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  color: semantic.primarySoft,

                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),

                child: Icon(
                  isPdf ? Icons.picture_as_pdf_outlined : Icons.image_outlined,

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
                      document.fileName,

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    Text(
                      '${document.fileType.toUpperCase()}'
                      ' • '
                      '${_formatFileSize(document.fileSize)}',

                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppSpacing.sm),

              Icon(
                Icons.info_outline_rounded,

                color: colors.onSurfaceVariant,
                size: 20,
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        Text(
          t.readOnlyFile,

          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // ERROR MESSAGE
  // ==========================================

  Widget _buildOperationError() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(AppSpacing.md),

      decoration: BoxDecoration(
        color: semantic.dangerSoft,

        borderRadius: BorderRadius.circular(AppRadii.md),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.error_outline_rounded, color: colors.error),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Text(
              _operationError!(Translations.of(context)),

              style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // MAIN BOTTOM SHEET
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final translations = Translations.of(context);
    final t = translations.documents;

    final today = DateUtils.dateOnly(DateTime.now());

    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return PopScope<bool>(
      canPop: !_isBusy,

      child: Padding(
        padding: EdgeInsets.only(bottom: keyboardHeight),

        child: SafeArea(
          top: false,

          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.92,
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                // ==================================
                // SHEET HANDLE
                // ==================================

                const SizedBox(height: AppSpacing.md),

                Container(
                  width: 36,
                  height: 4,

                  decoration: BoxDecoration(
                    color: colors.outlineVariant,

                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),

                // ==================================
                // HEADER
                // ==================================
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              t.editDocument,

                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: AppSpacing.xs),

                            Text(
                              t.forms.editSubtitle,

                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: _isBusy
                            ? null
                            : () {
                                Navigator.of(context).pop(false);
                              },

                        tooltip: t.actions.close,

                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // ==================================
                // SCROLLABLE FORM
                // ==================================
                Flexible(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,

                    padding: const EdgeInsets.all(AppSpacing.lg),

                    child: Form(
                      key: _formKey,

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          // DOCUMENT TITLE

                          TextFormField(
                            controller: _titleController,

                            enabled: !_isBusy,

                            textCapitalization: TextCapitalization.sentences,

                            decoration: InputDecoration(
                              labelText: '${t.documentTitle} *',

                              hintText: t.documentTitleHint,
                            ),

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return t.validation.titleRequired;
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: AppSpacing.xl),

                          // CATEGORY SELECTOR
                          DocumentCategorySelector(
                            categories: _categories,

                            selectedCategory: _selectedCategory,

                            enabled: !_isBusy,

                            onCategorySelected: (category) {
                              setState(() {
                                _selectedCategory = category;
                              });
                            },

                            onAddCategory: _addCategory,
                          ),

                          const SizedBox(height: AppSpacing.xl),

                          // ORIGINAL FILE
                          _buildOriginalFile(),

                          const SizedBox(height: AppSpacing.xl),

                          // DOCUMENT NUMBER
                          TextFormField(
                            controller: _numberController,

                            enabled: !_isBusy,

                            autocorrect: false,

                            enableSuggestions: false,

                            decoration: InputDecoration(
                              labelText: '${t.documentNumber} (${t.optional})',

                              hintText: t.documentNumberHint,
                            ),
                          ),

                          const SizedBox(height: AppSpacing.xl),

                          // ISSUE DATE
                          DocumentDateField(
                            label: '${t.expiry.issueDate} (${t.optional})',

                            placeholder: t.expiry.selectIssueDate,

                            selectedDate: _issueDate,

                            firstDate: DateTime(1900),

                            lastDate: today,

                            enabled: !_isBusy,

                            onDateChanged: (date) {
                              setState(() {
                                _issueDate = date;

                                if (_expiryDate != null &&
                                    date != null &&
                                    _expiryDate!.isBefore(date)) {
                                  _expiryDate = null;
                                }

                                _expiryError = null;
                              });
                            },
                          ),

                          const SizedBox(height: AppSpacing.lg),

                          const Divider(),

                          // EXPIRY TOGGLE
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,

                            title: Text(t.expiry.hasExpiry),

                            subtitle: Text(t.expiry.hasExpiryDescription),

                            value: _hasExpiry,

                            onChanged: _isBusy
                                ? null
                                : (value) {
                                    setState(() {
                                      _hasExpiry = value;

                                      _expiryError = null;

                                      if (!value) {
                                        _expiryDate = null;
                                      }
                                    });
                                  },
                          ),

                          // EXPIRY DATE
                          if (_hasExpiry) ...[
                            const SizedBox(height: AppSpacing.md),

                            DocumentDateField(
                              label: t.expiry.expiryDate,

                              placeholder: t.expiry.selectExpiryDate,

                              selectedDate: _expiryDate,

                              firstDate: _issueDate ?? DateTime(1900),

                              lastDate: DateTime(2100, 12, 31),

                              isRequired: true,

                              enabled: !_isBusy,

                              errorText: _expiryError?.call(translations),

                              onDateChanged: (date) {
                                setState(() {
                                  _expiryDate = date;
                                  _expiryError = null;
                                });
                              },
                            ),

                            const SizedBox(height: AppSpacing.md),

                            // REMINDER PREFERENCE
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,

                              title: Text(t.reminders.title),

                              subtitle: Text(t.reminders.notificationPending),

                              value: _reminderEnabled,

                              onChanged: _isBusy
                                  ? null
                                  : (value) {
                                      setState(() {
                                        _reminderEnabled = value;
                                      });
                                    },
                            ),
                          ],

                          // OPERATION ERROR
                          if (_operationError != null) ...[
                            const SizedBox(height: AppSpacing.lg),

                            _buildOperationError(),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),

                const Divider(height: 1),

                // ==================================
                // SAVE CHANGES BUTTON
                // ==================================
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),

                  child: SizedBox(
                    width: double.infinity,

                    child: FilledButton.icon(
                      onPressed: _isBusy ? null : _saveChanges,

                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.lg,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.action),
                        ),
                      ),

                      icon: _isSaving
                          ? SizedBox(
                              width: 20,
                              height: 20,

                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.primary,
                              ),
                            )
                          : const Icon(Icons.save_outlined),

                      label: Text(
                        _isSaving ? t.forms.updating : t.actions.saveChanges,
                      ),
                    ),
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
