import 'dart:async';

import 'package:flutter/material.dart';

import '../../database/repositories/document_category_repository.dart';
import 'models/document_category_model.dart';
import 'utils/document_search_helper.dart';
import 'utils/document_category_localizer.dart';
import 'utils/document_error_localizer.dart';
import 'widgets/document_category_filter.dart';
import 'widgets/manage_document_categories_sheet.dart';

import '../../database/repositories/document_repository.dart';
import '../../theme/app_theme.dart';
import '../../i18n/strings.g.dart';
import 'document_details_screen.dart';
import 'models/document_model.dart';

import 'widgets/documents_header.dart';
import 'widgets/document_storage_overview.dart';
import 'widgets/document_expiry_alert.dart';
import 'widgets/document_search_field.dart';
import 'widgets/document_filters.dart';
import 'widgets/document_card.dart';
import 'widgets/add_document_button.dart';
import 'widgets/add_document_sheet.dart';
import 'widgets/edit_document_sheet.dart';
import 'widgets/renew_document_sheet.dart';
import 'widgets/document_renewal_dialog.dart';

class DocumentsPage extends StatefulWidget {
  const DocumentsPage({super.key});

  @override
  State<DocumentsPage> createState() => _DocumentsPageState();
}

class _DocumentsPageState extends State<DocumentsPage> {
  final DocumentRepository _repository = DocumentRepository();
  final _categoryRepository = DocumentCategoryRepository();
  StreamSubscription<List<DocumentCategory>>? _categorySubscription;
  List<String> _categories = [...DocumentCategoryRepository.defaultCategories];
  String? _selectedCategory;
  bool _categoriesReady = false;
  Object? _categoryLoadError;

  final TextEditingController _searchController = TextEditingController();

  late final Stream<List<Document>> _documentsStream;

  DocumentFilter _selectedFilter = DocumentFilter.all;

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _documentsStream = _repository.watchDocuments();
    _categorySubscription = _categoryRepository.watchCategories().listen(
      _onCategoriesChanged,
      onError: (Object error, StackTrace stackTrace) {
        if (!mounted) return;
        setState(() => _categoryLoadError = error);
      },
    );
  }

  @override
  void dispose() {
    _categorySubscription?.cancel();
    _searchController.dispose();

    super.dispose();
  }

  // ==========================================
  // SEARCH
  // ==========================================

  void _onCategoriesChanged(List<DocumentCategory> categories) {
    if (!mounted) return;
    final names = <String>{
      ...DocumentCategoryRepository.defaultCategories,
      ...categories.map((category) => category.name),
    }.toList();
    setState(() {
      _categories = names;
      _categoriesReady = true;
      _categoryLoadError = null;
      if (!names.contains(_selectedCategory)) {
        _selectedCategory = null;
      }
    });
  }

  void _onCategoryChanged(String? category) {
    setState(() => _selectedCategory = category);
  }

  Future<void> _manageCategories() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.sheet),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (_) => const ManageDocumentCategoriesSheet(),
    );
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  // ==========================================
  // STATUS FILTER
  // ==========================================

  void _onFilterChanged(DocumentFilter filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  // ==========================================
  // FILTER DOCUMENTS
  // ==========================================

  List<Document> _filterDocuments(List<Document> documents) {
    final terms = DocumentSearchHelper.getSearchTerms(_searchQuery);

    return documents.where((document) {
      final bool matchesFilter;

      switch (_selectedFilter) {
        case DocumentFilter.all:
          matchesFilter = true;
          break;

        case DocumentFilter.valid:
          matchesFilter = document.status == DocumentStatus.valid;
          break;

        case DocumentFilter.expiring:
          matchesFilter = document.status == DocumentStatus.expiring;
          break;

        case DocumentFilter.expired:
          matchesFilter = document.status == DocumentStatus.expired;
          break;
      }

      // MATCH ENGLISH AND LOCALIZED CATEGORY NAMES
      final matchesSearch = DocumentSearchHelper.matchesTerms(
        document,
        terms,
        categoryLocalizer: (category) {
          return DocumentCategoryLocalizer.localize(context, category);
        },
      );

      // MATCH SELECTED CATEGORY
      final matchesCategory =
          _selectedCategory == null || document.category == _selectedCategory;

      return matchesFilter && matchesSearch && matchesCategory;
    }).toList();
  }

  // ==========================================
  // VIEW EXPIRED DOCUMENTS
  // ==========================================

  void _viewExpiredDocuments() {
    _searchController.clear();

    setState(() {
      _searchQuery = '';
      _selectedFilter = DocumentFilter.expired;
      _selectedCategory = null;
    });
  }

  // ==========================================
  // SNACKBAR
  // ==========================================

  void _showMessage(String Function(Translations) message) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message(Translations.of(context)))));
  }

  // ==========================================
  // ADD DOCUMENT
  // ==========================================

  Future<void> _addDocument() async {
    final saved = await showModalBottomSheet<bool>(
      context: context,

      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,

      backgroundColor: Theme.of(context).colorScheme.surface,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.sheet),
        ),
      ),

      clipBehavior: Clip.antiAlias,

      builder: (sheetContext) {
        return const AddDocumentSheet();
      },
    );

    if (!mounted) return;

    if (saved == true) {
      _showMessage((t) => t.documents.messages.saved);
    }
  }
  // ==========================================
  // VIEW DOCUMENT
  // ==========================================

  Future<void> _viewDocument(Document document) async {
    try {
      await _repository.openDocument(document.id);
    } catch (error) {
      _showMessage(
        (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.errors.openError,
        ),
      );
    }
  }

  // ==========================================
  // EDIT DOCUMENT
  // ==========================================

  Future<void> _editDocument(Document document) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,

      backgroundColor: Theme.of(context).colorScheme.surface,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.sheet),
        ),
      ),

      clipBehavior: Clip.antiAlias,

      builder: (sheetContext) {
        return EditDocumentSheet(document: document);
      },
    );

    if (!mounted) return;

    if (saved == true) {
      _showMessage((t) => t.documents.messages.updated);
    }
  }

  // ==========================================
  // RENEW DOCUMENT
  // ==========================================

  Future<void> _renewDocument(Document document) async {
    final action = await DocumentRenewalDialog.show(
      context: context,
      document: document,
    );

    if (!mounted) return;

    if (action == DocumentRenewalAction.cancel) {
      return;
    }

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,

      backgroundColor: Theme.of(context).colorScheme.surface,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.sheet),
        ),
      ),

      clipBehavior: Clip.antiAlias,

      builder: (sheetContext) {
        return RenewDocumentSheet(document: document, action: action);
      },
    );

    if (!mounted) return;

    if (saved == true) {
      _showMessage((t) => t.documents.messages.renewed);
    }
  }

  // ==========================================
  // DELETE DOCUMENT
  // ==========================================

  Future<void> _deleteDocument(Document document) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final t = Translations.of(dialogContext).documents;
        return AlertDialog(
          title: Text(t.dialogs.deleteTitle),

          content: Text(
            '${t.dialogs.deleteMessage(title: document.title)}\n\n'
            '${t.dialogs.irreversibleAction}',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(t.actions.cancel),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(dialogContext).colorScheme.error,
              ),
              child: Text(t.actions.delete),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      await _repository.deleteDocument(document.id);

      _showMessage((t) => t.documents.messages.deleted);
    } catch (error) {
      _showMessage(
        (t) => DocumentErrorLocalizer.translate(
          t,
          error,
          fallback: t.documents.errors.deleteError,
        ),
      );
    }
  }

  // ==========================================
  // EMPTY STATE
  // ==========================================

  Widget _buildEmptyState({required bool hasDocuments}) {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xl,
        horizontal: AppSpacing.lg,
      ),

      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,

            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),

            child: Icon(
              hasDocuments
                  ? Icons.search_off_rounded
                  : Icons.folder_open_rounded,
              size: 38,
              color: colors.primary,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          Text(
            hasDocuments
                ? t.emptyStates.noMatchingDocuments
                : t.emptyStates.noDocuments,

            textAlign: TextAlign.center,

            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            hasDocuments
                ? t.emptyStates.noMatchingDescription
                : t.emptyStates.noDocumentsDescription,

            textAlign: TextAlign.center,

            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          if (hasDocuments)
            OutlinedButton(
              onPressed: () {
                _searchController.clear();

                setState(() {
                  _searchQuery = '';
                  _selectedFilter = DocumentFilter.all;
                  _selectedCategory = null;
                });
              },
              child: Text(t.actions.clearFilters),
            ),
        ],
      ),
    );
  }

  // ==========================================
  // ERROR STATE
  // ==========================================

  Widget _buildErrorState(Object error) {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: theme.colorScheme.error,
            ),

            const SizedBox(height: AppSpacing.lg),

            Text(
              DocumentErrorLocalizer.localize(
                context,
                error,
                fallback: t.errors.loadError,
              ),
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.sm),

            Text(t.errors.loadErrorDescription, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // MAIN SCREEN
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).documents;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      floatingActionButton: AddDocumentButton(onPressed: _addDocument),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: SafeArea(
        bottom: false,

        child: Column(
          children: [
            // ==================================
            // FIXED HEADER
            // ==================================

            const Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
              ),

              child: DocumentsHeader(),
            ),

            // ==================================
            // DATABASE STREAM
            // ==================================
            Expanded(
              child: StreamBuilder<List<Document>>(
                stream: _documentsStream,

                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return _buildErrorState(snapshot.error!);
                  }

                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final documents = snapshot.data!;

                  final filteredDocuments = _filterDocuments(documents);

                  // ==================================
                  // DOCUMENT STATISTICS
                  // ==================================

                  final totalCount = documents.length;

                  final validCount = documents
                      .where(
                        (document) => document.status == DocumentStatus.valid,
                      )
                      .length;

                  final expiringCount = documents
                      .where(
                        (document) =>
                            document.status == DocumentStatus.expiring,
                      )
                      .length;

                  final expiredCount = documents
                      .where(
                        (document) => document.status == DocumentStatus.expired,
                      )
                      .length;

                  final totalStorageBytes = documents.fold<int>(
                    0,
                    (total, document) => total + document.fileSize,
                  );

                  // ==================================
                  // SCROLLABLE CONTENT
                  // ==================================

                  return CustomScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,

                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),

                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            // STORAGE OVERVIEW
                            DocumentStorageOverview(
                              documentCount: totalCount,
                              totalStorageBytes: totalStorageBytes,
                            ),

                            const SizedBox(height: AppSpacing.lg),

                            // EXPIRY ALERT
                            if (expiredCount > 0) ...[
                              DocumentExpiryAlert(
                                expiredCount: expiredCount,
                                onViewPressed: _viewExpiredDocuments,
                              ),

                              const SizedBox(height: AppSpacing.lg),
                            ],

                            // SEARCH FIELD
                            DocumentSearchField(
                              controller: _searchController,
                              onChanged: _onSearchChanged,
                            ),

                            const SizedBox(height: AppSpacing.lg),

                            // STATUS FILTERS
                            DocumentFilters(
                              selectedFilter: _selectedFilter,
                              totalCount: totalCount,
                              validCount: validCount,
                              expiringCount: expiringCount,
                              expiredCount: expiredCount,
                              onFilterChanged: _onFilterChanged,
                            ),

                            const SizedBox(height: AppSpacing.xxl),

                            DocumentCategoryFilter(
                              categories: _categories,
                              selectedCategory: _selectedCategory,
                              onCategoryChanged: _onCategoryChanged,
                              onManagePressed: _manageCategories,
                            ),
                            if (!_categoriesReady && _categoryLoadError == null)
                              const LinearProgressIndicator(),
                            if (_categoryLoadError != null)
                              Text(
                                DocumentErrorLocalizer.localize(
                                  context,
                                  _categoryLoadError!,
                                  fallback: t.categoryManagement.loadError,
                                ),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.error,
                                ),
                              ),
                            const SizedBox(height: AppSpacing.xxl),

                            // DOCUMENT LIST HEADER
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    t.myDocuments,
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                Text(
                                  t.documentCount(
                                    count: filteredDocuments.length,
                                    total: totalCount,
                                  ),

                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: AppSpacing.md),

                            if (filteredDocuments.isEmpty)
                              _buildEmptyState(
                                hasDocuments: documents.isNotEmpty,
                              ),
                          ]),
                        ),
                      ),

                      // ==================================
                      // DOCUMENT CARDS
                      // ==================================
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),

                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final document = filteredDocuments[index];

                            return Padding(
                              key: ValueKey(document.id),

                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.md,
                              ),

                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => Navigator.of(context).push<void>(
                                  MaterialPageRoute<void>(
                                    builder: (_) => DocumentDetailsPage(
                                      document: document,
                                      onView: () => _viewDocument(document),
                                    ),
                                  ),
                                ),
                                child: DocumentCard(
                                  document: document,
                                  onView: () => _viewDocument(document),
                                  onEdit: () => _editDocument(document),
                                  onDelete: () => _deleteDocument(document),
                                  onRenew: () => _renewDocument(document),
                                ),
                              ),
                            );
                          }, childCount: filteredDocuments.length),
                        ),
                      ),

                      // SPACE FOR FLOATING BUTTON
                      const SliverToBoxAdapter(child: SizedBox(height: 100)),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
