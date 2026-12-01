import 'dart:math';

import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../core/exceptions/document_exception.dart';
import '../../../i18n/strings.g.dart';
import '../../../services/document_storage_service.dart';
import '../../../database/repositories/document_repository.dart';
import '../../../database/repositories/document_category_repository.dart';

import '../models/document_model.dart';
import '../utils/document_error_localizer.dart';

import 'document_category_selector.dart';
import 'document_file_picker.dart';
import 'document_date_field.dart';
import 'document_renewal_dialog.dart';

class AddDocumentSheet extends StatefulWidget {
  const AddDocumentSheet({super.key, this.renewalDocument, this.renewalAction})
    : assert(
        (renewalDocument == null && renewalAction == null) ||
            (renewalDocument != null &&
                (renewalAction == DocumentRenewalAction.replace ||
                    renewalAction == DocumentRenewalAction.keepBoth)),
      );

  final Document? renewalDocument;
  final DocumentRenewalAction? renewalAction;

  bool get isRenewal => renewalDocument != null;

  @override
  State<AddDocumentSheet> createState() => _AddDocumentSheetState();
}

class _AddDocumentSheetState extends State<AddDocumentSheet> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _numberController = TextEditingController();

  final _storageService = DocumentStorageService();
  final _repository = DocumentRepository();
  final _categoryRepository = DocumentCategoryRepository();

  List<String> _categories = [...DocumentCategoryRepository.defaultCategories];

  String? _selectedCategory;
  StoredDocumentFile? _selectedFile;

  DateTime? _issueDate;
  DateTime? _expiryDate;

  bool _hasExpiry = false;
  bool _reminderEnabled = true;

  bool _isPickingFile = false;
  bool _isSaving = false;
  bool _isClosing = false;
  bool _isManagingCategory = false;

  bool _allowPop = false;

  String Function(Translations)? _categoryError;
  String Function(Translations)? _fileError;
  String Function(Translations)? _expiryError;
  String Function(Translations)? _operationError;

  bool _renewedDocumentSaved = false;
  bool _saveUncertain = false;

  bool get _isRenewal => widget.isRenewal;

  bool get _shouldReplace =>
      widget.renewalAction == DocumentRenewalAction.replace;

  // Files awaiting cleanup.
  final Set<String> _pendingCleanup = {};

  // Reuse the same ID if saving needs to be retried.
  String? _documentId;

  bool get _isBusy =>
      _isPickingFile || _isSaving || _isClosing || _isManagingCategory;

  bool get _canEditForm =>
      !_isBusy && !_renewedDocumentSaved && !_saveUncertain;

  @override
  void initState() {
    super.initState();

    final original = widget.renewalDocument;

    if (original != null) {
      _titleController.text = original.title;

      _selectedCategory = original.category;

      if (!_categories.contains(original.category)) {
        _categories.add(original.category);
      }

      _hasExpiry = original.hasExpiry;

      _reminderEnabled = original.reminderEnabled;
    }

    _loadCategories();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  // ==========================================
  // GENERATE DOCUMENT ID
  // ==========================================

  String _generateId() {
    final random = Random.secure();

    return List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  // ==========================================
  // LOAD CATEGORIES
  // ==========================================

  Future<void> _loadCategories() async {
    try {
      final customCategories = await _categoryRepository.getAllCategories();

      if (!mounted) return;

      setState(() {
        _categories = {
          ...DocumentCategoryRepository.defaultCategories,
          ...customCategories.map((category) => category.name),
          ?_selectedCategory,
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
    if (!_canEditForm) return;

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
        _categoryError = null;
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
  // SELECT OR CAPTURE FILE
  // ==========================================

  Future<void> _pickFile({required bool useCamera}) async {
    if (!_canEditForm) return;

    setState(() {
      _isPickingFile = true;
      _fileError = null;
      _operationError = null;
    });

    try {
      final newFile = useCamera
          ? await _storageService.captureDocument()
          : await _storageService.pickDocument();

      // User cancelled the native picker.
      if (newFile == null) return;

      _pendingCleanup.add(newFile.filePath);

      if (!mounted) {
        await _repository.discardUnsavedFile(newFile.filePath);
        return;
      }

      final previousFile = _selectedFile;

      setState(() {
        _selectedFile = newFile;
        _documentId = null;
      });

      // Clean up the previous selection only after
      // successfully obtaining the replacement.
      if (previousFile != null && previousFile.filePath != newFile.filePath) {
        await _repository.discardUnsavedFile(previousFile.filePath);

        _pendingCleanup.remove(previousFile.filePath);
      }
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: useCamera
              ? t.documents.errors.cameraError
              : t.documents.errors.filePickError,
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isPickingFile = false;
        });
      }
    }
  }

  // ==========================================
  // REMOVE SELECTED FILE
  // ==========================================

  Future<void> _removeFile() async {
    final file = _selectedFile;

    if (file == null || !_canEditForm) return;

    setState(() {
      _isPickingFile = true;
      _operationError = null;
    });

    try {
      await _repository.discardUnsavedFile(file.filePath);

      _pendingCleanup.remove(file.filePath);

      if (!mounted) return;

      setState(() {
        _selectedFile = null;
        _documentId = null;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.errors.fileRemoveError,
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isPickingFile = false;
        });
      }
    }
  }

  // ==========================================
  // CLEAN UP UNSAVED FILES
  // ==========================================

  Future<void> _cleanupUnsavedFiles({String? exceptPath}) async {
    for (final path in _pendingCleanup.toList()) {
      if (path == exceptPath) continue;

      await _repository.discardUnsavedFile(path);

      _pendingCleanup.remove(path);
    }
  }

  // ==========================================
  // CLOSE BOTTOM SHEET
  // ==========================================

  void _finish(bool saved) {
    if (!mounted) return;

    setState(() {
      _allowPop = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      Navigator.of(context).pop(saved);
    });
  }

  Future<void> _closeSheet() async {
    if (_isBusy) return;

    setState(() {
      _isClosing = true;
      _operationError = null;
    });

    try {
      await _cleanupUnsavedFiles();

      _finish(_renewedDocumentSaved);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isClosing = false;

        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.errors.cleanupError,
        );
      });
    }
  }

  // ==========================================
  // VALIDATE FORM
  // ==========================================

  bool _validateForm() {
    final textFieldsValid = _formKey.currentState?.validate() ?? false;

    String Function(Translations)? categoryError;
    String Function(Translations)? fileError;
    String Function(Translations)? expiryError;

    if (_selectedCategory == null) {
      categoryError = (t) => t.documents.validation.categoryRequired;
    }

    if (_selectedFile == null) {
      fileError = (t) => t.documents.validation.fileRequired;
    }

    if (_hasExpiry) {
      if (_expiryDate == null) {
        expiryError = (t) => t.documents.validation.expiryDateRequired;
      } else if (_issueDate != null && _expiryDate!.isBefore(_issueDate!)) {
        expiryError = (t) => t.documents.validation.invalidExpiryDate;
      }
    }

    setState(() {
      _categoryError = categoryError;
      _fileError = fileError;
      _expiryError = expiryError;
      _operationError = null;
    });

    return textFieldsValid &&
        categoryError == null &&
        fileError == null &&
        expiryError == null;
  }

  // ==========================================
  // SAVE DOCUMENT
  // ==========================================

  Future<void> _saveDocument() async {
    if (_isBusy || _saveUncertain) return;

    FocusScope.of(context).unfocus();

    // If insertion succeeded but removing the
    // previous document failed, retry removal only.
    if (_renewedDocumentSaved) {
      await _removePreviousDocument();
      return;
    }

    if (!_validateForm()) return;

    setState(() {
      _isSaving = true;
    });

    final file = _selectedFile!;
    final now = DateTime.now();

    final id = _documentId ??= _generateId();

    final documentNumber = _numberController.text.trim();

    final document = Document(
      id: id,

      title: _titleController.text.trim(),
      category: _selectedCategory!,

      filePath: file.filePath,
      fileName: file.fileName,
      fileType: file.fileType,
      fileSize: file.fileSize,

      documentNumber: documentNumber.isEmpty ? null : documentNumber,

      issueDate: _issueDate,

      expiryDate: _hasExpiry ? _expiryDate : null,

      reminderEnabled: _hasExpiry && _reminderEnabled,

      createdAt: now,
      updatedAt: now,
    );

    try {
      // Remove abandoned file selections.
      await _cleanupUnsavedFiles(exceptPath: file.filePath);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;

        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.errors.cleanupError,
        );
      });

      return;
    }

    try {
      // Always save the new document first.
      await _repository.insertDocument(document);

      // The database now owns this file.
      _pendingCleanup.remove(file.filePath);
    } catch (error) {
      // Unknown failures and uncertain writes must preserve the file.
      final uncertain =
          error is! DocumentException ||
          error.code == DocumentErrorCode.documentSaveUncertain ||
          error.code == DocumentErrorCode.unknown ||
          error.code == DocumentErrorCode.databaseOperationFailed ||
          error.code == DocumentErrorCode.databaseFlushFailed;

      if (uncertain) {
        _pendingCleanup.remove(file.filePath);
      }

      if (!mounted) return;

      setState(() {
        _isSaving = false;
        _saveUncertain = uncertain;
        _operationError = uncertain
            ? (t) => t.documents.errors.saveUncertain
            : (t) => DocumentErrorLocalizer.translate(
                t,
                error,
                fallback: t.documents.errors.saveError,
              );
      });

      return;
    }

    if (!mounted) return;

    // Normal creation or renewal with Keep Both.
    if (!_isRenewal || !_shouldReplace) {
      _finish(true);
      return;
    }

    // Replacement document was successfully saved.
    setState(() {
      _renewedDocumentSaved = true;
      _isSaving = false;
    });

    // Only now attempt to remove the previous version.
    await _removePreviousDocument();
  }

  Future<void> _removePreviousDocument() async {
    if (_isBusy) return;

    final original = widget.renewalDocument;

    if (original == null || !_shouldReplace || !_renewedDocumentSaved) {
      return;
    }

    setState(() {
      _isSaving = true;
      _operationError = null;
    });

    try {
      await _repository.deleteDocument(original.id);

      // Also retry physical file cleanup if metadata
      // was removed during an earlier failed attempt.
      await _repository.discardUnsavedFile(original.filePath);

      if (!mounted) return;

      _finish(true);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;

        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          DocumentException(DocumentErrorCode.renewalIncomplete, cause: error),
        );
      });
    }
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
  // RENEWAL INFORMATION
  // ==========================================

  Widget _buildRenewalInfo() {
    final t = Translations.of(context).documents;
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
          Icon(
            _shouldReplace ? Icons.autorenew_rounded : Icons.file_copy_outlined,
            color: colors.primary,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _shouldReplace
                      ? t.renewal.replacePrevious
                      : t.renewal.keepBoth,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _shouldReplace
                      ? t.renewal.replaceBanner
                      : t.renewal.keepBothBanner,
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
  // MAIN BOTTOM SHEET
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final t = translations.documents;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final today = DateUtils.dateOnly(DateTime.now());

    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return PopScope<bool>(
      canPop: _allowPop,

      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_allowPop) {
          _closeSheet();
        }
      },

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
                // DRAG HANDLE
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
                              _isRenewal ? t.renewDocument : t.addDocument,

                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: AppSpacing.xs),

                            Text(
                              _isRenewal
                                  ? t.forms.renewSubtitle
                                  : t.forms.addSubtitle,

                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: _isBusy ? null : _closeSheet,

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
                          if (_isRenewal) ...[
                            _buildRenewalInfo(),
                            const SizedBox(height: AppSpacing.xl),
                          ],

                          // DOCUMENT TITLE
                          TextFormField(
                            controller: _titleController,

                            enabled: _canEditForm,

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

                            enabled: _canEditForm,

                            errorText: _categoryError?.call(translations),

                            onCategorySelected: (category) {
                              setState(() {
                                _selectedCategory = category;

                                _categoryError = null;
                              });
                            },

                            onAddCategory: _addCategory,
                          ),

                          const SizedBox(height: AppSpacing.xl),

                          // FILE PICKER
                          DocumentFilePicker(
                            selectedFile: _selectedFile,

                            enabled: _canEditForm,

                            isLoading: _isPickingFile,

                            errorText: _fileError?.call(translations),

                            onBrowse: () {
                              _pickFile(useCamera: false);
                            },

                            onCapture: () {
                              _pickFile(useCamera: true);
                            },

                            onRemove: _removeFile,
                          ),

                          const SizedBox(height: AppSpacing.xl),

                          // DOCUMENT NUMBER
                          TextFormField(
                            controller: _numberController,

                            enabled: _canEditForm,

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

                            enabled: _canEditForm,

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

                            onChanged: !_canEditForm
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

                          // EXPIRY DATE AND REMINDERS
                          if (_hasExpiry) ...[
                            const SizedBox(height: AppSpacing.md),

                            DocumentDateField(
                              label: t.expiry.expiryDate,

                              placeholder: t.expiry.selectExpiryDate,

                              selectedDate: _expiryDate,

                              firstDate: _issueDate ?? DateTime(1900),

                              lastDate: DateTime(2100, 12, 31),

                              isRequired: true,

                              enabled: _canEditForm,

                              errorText: _expiryError?.call(translations),

                              onDateChanged: (date) {
                                setState(() {
                                  _expiryDate = date;

                                  _expiryError = null;
                                });
                              },
                            ),

                            const SizedBox(height: AppSpacing.md),

                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,

                              title: Text(t.reminders.title),

                              subtitle: Text(t.reminders.notificationPending),

                              value: _reminderEnabled,

                              onChanged: !_canEditForm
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
                // FIXED SAVE BUTTON
                // ==================================
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),

                  child: SizedBox(
                    width: double.infinity,

                    child: FilledButton.icon(
                      onPressed: _isBusy || _saveUncertain
                          ? null
                          : _saveDocument,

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
                        _isSaving
                            ? t.forms.saving
                            : _renewedDocumentSaved
                            ? t.renewal.retryRemoval
                            : _isRenewal
                            ? t.actions.saveRenewedDocument
                            : t.actions.saveDocument,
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
