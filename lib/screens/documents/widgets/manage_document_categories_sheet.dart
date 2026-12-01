import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';
import '../utils/document_category_localizer.dart';
import '../utils/document_error_localizer.dart';

import '../../../database/repositories/document_category_repository.dart';
import '../../../database/repositories/document_repository.dart';

import '../models/document_category_model.dart';
import '../models/document_model.dart';
import 'rename_document_category_dialog.dart';
import 'delete_document_category_dialog.dart';

class ManageDocumentCategoriesSheet extends StatefulWidget {
  const ManageDocumentCategoriesSheet({super.key});

  @override
  State<ManageDocumentCategoriesSheet> createState() =>
      _ManageDocumentCategoriesSheetState();
}

class _ManageDocumentCategoriesSheetState
    extends State<ManageDocumentCategoriesSheet> {
  final _categoryRepository = DocumentCategoryRepository();

  final _documentRepository = DocumentRepository();

  late final Stream<List<DocumentCategory>> _categoriesStream;

  late final Stream<List<Document>> _documentsStream;

  bool _isBusy = false;

  String Function(Translations)? _operationError;

  // ==========================================
  // INITIALIZATION
  // ==========================================

  @override
  void initState() {
    super.initState();

    _categoriesStream = _categoryRepository.watchCategories();

    _documentsStream = _documentRepository.watchDocuments();
  }

  // ==========================================
  // COUNT DOCUMENTS BY CATEGORY
  // ==========================================

  Map<String, int> _buildCategoryCounts(List<Document> documents) {
    final counts = <String, int>{};

    for (final document in documents) {
      counts.update(document.category, (count) => count + 1, ifAbsent: () => 1);
    }

    return counts;
  }

  // ==========================================
  // ADD CUSTOM CATEGORY
  // ==========================================

  Future<void> _addCategory() async {
    if (_isBusy) return;

    setState(() {
      _isBusy = true;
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

              onFieldSubmitted: (value) {
                final name = value.trim();

                if (name.isNotEmpty) {
                  Navigator.pop(dialogContext, name);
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
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // RENAME CUSTOM CATEGORY
  // ==========================================

  Future<void> _renameCategory(DocumentCategory category) async {
    if (_isBusy) return;

    setState(() {
      _isBusy = true;
      _operationError = null;
    });

    try {
      final newName = await RenameDocumentCategoryDialog.show(
        context: context,
        category: category,
      );

      if (newName == null || !mounted) return;

      await _categoryRepository.renameCategory(
        id: category.id,
        newName: newName,
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.categoryManagement.renameRetry,
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DELETE CUSTOM CATEGORY
  // ==========================================

  Future<void> _deleteCategory(DocumentCategory category) async {
    if (_isBusy) return;

    setState(() {
      _isBusy = true;
      _operationError = null;
    });

    try {
      // Retrieve the latest category information.
      final currentCategory = await _categoryRepository.getCategoryById(
        category.id,
      );

      if (!mounted) return;

      if (currentCategory == null) {
        setState(() {
          _operationError = (t) => t.documents.validation.categoryNotFound;
        });
        return;
      }

      // Retrieve the current number of associated documents.
      final documentCount = await _categoryRepository.getCategoryDocumentCount(
        currentCategory.name,
      );

      if (!mounted) return;

      // Ask for confirmation before modifying the database.
      final confirmed = await DeleteDocumentCategoryDialog.show(
        context: context,
        category: currentCategory,
        documentCount: documentCount,
      );

      if (!confirmed || !mounted) return;

      // Transfer documents to Other and delete the category.
      await _categoryRepository.deleteCategory(currentCategory.id);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _operationError = (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.categoryManagement.deleteError,
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DEFAULT CATEGORIES
  // ==========================================

  Widget _buildDefaultCategories() {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);

    final colors = theme.colorScheme;

    final semantic = AppSemanticColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          t.categoryManagement.defaultCategories,

          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: AppSpacing.xs),

        Text(
          t.categoryManagement.defaultCategoryProtected,

          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        Wrap(
          spacing: AppSpacing.sm,

          runSpacing: AppSpacing.sm,

          children: DocumentCategoryRepository.defaultCategories.map((
            category,
          ) {
            return Chip(
              avatar: Icon(
                Icons.lock_outline_rounded,

                size: 15,

                color: colors.onSurfaceVariant,
              ),

              label: Text(
                DocumentCategoryLocalizer.localize(context, category),
              ),

              backgroundColor: semantic.inputSurface,

              side: BorderSide(color: colors.outlineVariant),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ==========================================
  // CUSTOM CATEGORY HEADER
  // ==========================================

  Widget _buildCustomCategoriesHeader() {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            t.categoryManagement.customCategories,

            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        TextButton.icon(
          onPressed: _isBusy ? null : _addCategory,

          icon: const Icon(Icons.add_rounded, size: 20),

          label: Text(t.categoryManagement.addCategory),
        ),
      ],
    );
  }

  // ==========================================
  // CUSTOM CATEGORY CARD
  // ==========================================

  Widget _buildCategoryCard({
    required DocumentCategory category,
    required int? documentCount,
  }) {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);

    final colors = theme.colorScheme;

    final semantic = AppSemanticColors.of(context);

    final countLabel = documentCount == null
        ? t.categoryManagement.documentCountUnavailable
        : t.categoryManagement.documentCount(count: documentCount);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),

      padding: const EdgeInsets.all(AppSpacing.md),

      decoration: BoxDecoration(
        color: semantic.inputSurface,

        borderRadius: BorderRadius.circular(AppRadii.lg),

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

                  maxLines: 2,

                  overflow: TextOverflow.ellipsis,

                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  countLabel,

                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: _isBusy ? null : () => _renameCategory(category),

            tooltip: t.categoryManagement.renameCategory,

            icon: const Icon(Icons.edit_outlined),

            color: colors.onSurfaceVariant,
          ),

          IconButton(
            onPressed: _isBusy ? null : () => _deleteCategory(category),

            tooltip: t.categoryManagement.deleteCategory,

            icon: const Icon(Icons.delete_outline_rounded),

            color: colors.error,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // EMPTY CUSTOM CATEGORIES
  // ==========================================

  Widget _buildEmptyState() {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);

    final colors = theme.colorScheme;

    final semantic = AppSemanticColors.of(context);

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(AppSpacing.xxl),

      decoration: BoxDecoration(
        color: semantic.inputSurface,

        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),

      child: Column(
        children: [
          Icon(
            Icons.create_new_folder_outlined,

            size: 42,

            color: colors.onSurfaceVariant,
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            t.categoryManagement.noCustomCategories,

            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          Text(
            t.categoryManagement.noCustomCategoriesDescription,

            textAlign: TextAlign.center,

            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // INFORMATION MESSAGE
  // ==========================================

  Widget _buildInformationMessage() {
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
          Icon(Icons.info_outline_rounded, color: colors.primary, size: 20),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Text(
              '${t.categoryManagement.deleteDescription} ${t.categoryManagement.filesPreserved}',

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
  // ERROR MESSAGE
  // ==========================================

  Widget _buildErrorMessage(String message) {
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
              message,

              style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // CUSTOM CATEGORIES STREAM
  // ==========================================

  Widget _buildCustomCategories() {
    return StreamBuilder<List<Document>>(
      stream: _documentsStream,
      builder: (context, documentSnapshot) {
        return StreamBuilder<List<DocumentCategory>>(
          stream: _categoriesStream,
          builder: (context, categorySnapshot) {
            final t = Translations.of(context).documents;
            if (categorySnapshot.hasError) {
              return _buildErrorMessage(
                DocumentErrorLocalizer.localize(
                  context,
                  categorySnapshot.error!,
                  fallback: t.categoryManagement.loadError,
                ),
              );
            }
            if (!categorySnapshot.hasData) {
              return const Padding(
                padding: EdgeInsets.all(AppSpacing.xl),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final categories = categorySnapshot.data!;
            if (categories.isEmpty) return _buildEmptyState();

            final countsAvailable =
                documentSnapshot.hasData && !documentSnapshot.hasError;
            final counts = _buildCategoryCounts(
              documentSnapshot.data ?? <Document>[],
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (documentSnapshot.hasError) ...[
                  _buildErrorMessage(
                    t.categoryManagement.documentCountUnavailable,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                for (final category in categories)
                  _buildCategoryCard(
                    category: category,
                    documentCount: countsAvailable
                        ? counts[category.name] ?? 0
                        : null,
                  ),
              ],
            );
          },
        );
      },
    );
  }

  // ==========================================
  // MAIN BOTTOM SHEET
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);

    final colors = theme.colorScheme;

    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return PopScope(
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
                // ==============================
                // DRAG HANDLE
                // ==============================

                const SizedBox(height: AppSpacing.md),

                Container(
                  width: 36,

                  height: 4,

                  decoration: BoxDecoration(
                    color: colors.outlineVariant,

                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),

                // ==============================
                // HEADER
                // ==============================
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              t.categoryManagement.title,

                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: AppSpacing.xs),

                            Text(
                              t.categoryManagement.subtitle,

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
                                Navigator.of(context).pop();
                              },

                        tooltip: t.actions.close,

                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),

                if (_isBusy) const LinearProgressIndicator(),

                const Divider(height: 1),

                // ==============================
                // SCROLLABLE CONTENT
                // ==============================
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        _buildDefaultCategories(),

                        const SizedBox(height: AppSpacing.lg),

                        const Divider(),

                        const SizedBox(height: AppSpacing.sm),

                        _buildCustomCategoriesHeader(),

                        const SizedBox(height: AppSpacing.sm),

                        _buildCustomCategories(),

                        const SizedBox(height: AppSpacing.lg),

                        _buildInformationMessage(),

                        if (_operationError != null) ...[
                          const SizedBox(height: AppSpacing.md),

                          _buildErrorMessage(
                            _operationError!(Translations.of(context)),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                const Divider(height: 1),

                // ==============================
                // FIXED DONE BUTTON
                // ==============================
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),

                  child: SizedBox(
                    width: double.infinity,

                    child: FilledButton(
                      onPressed: _isBusy
                          ? null
                          : () {
                              Navigator.of(context).pop();
                            },

                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.lg,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.action),
                        ),
                      ),

                      child: Text(t.actions.done),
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
