import 'package:flutter/foundation.dart';
import 'package:tostore/tostore.dart';

import '../app_database.dart';
import '../../core/exceptions/document_exception.dart';
import '../../screens/documents/models/document_category_model.dart';

class DocumentCategoryRepository {
  DocumentCategoryRepository({ToStore? database})
    : _db = database ?? AppDatabase.instance;

  final ToStore _db;

  static const int _pageSize = 500;

  static const String _table = 'document_categories';
  static const String _documentsTable = 'documents';
  static const String _fallbackCategory = 'Other';

  // ==========================================
  // DEFAULT DOCUMENT CATEGORIES
  // ==========================================

  static const List<String> defaultCategories = [
    'Personal',
    'Health',
    'Identity',
    'Vehicle',
    'Education',
    'Employment',
    'Financial',
    'Legal',
    'Other',
  ];

  static const _reservedNames = {
    'all',
    'personal',
    'health',
    'identity',
    'vehicle',
    'education',
    'employment',
    'financial',
    'legal',
    'other',
    'الكل',
    'شخصي',
    'الصحة',
    'الهوية',
    'المركبات',
    'التعليم',
    'العمل',
    'مالية',
    'قانونية',
    'أخرى',
  };

  // ==========================================
  // VALIDATE CATEGORY NAME
  // ==========================================

  bool _isReservedName(String name) {
    final normalized = DocumentCategory.normalizeName(name);
    return {
      ..._reservedNames,
      'شخصية',
      'صحية',
      'تعليمية',
      'وظيفية',
    }.any((reserved) => DocumentCategory.normalizeName(reserved) == normalized);
  }

  String _validateCategoryName(String name) {
    final trimmedName = name.trim();

    final normalizedName = DocumentCategory.normalizeName(trimmedName);

    if (normalizedName.isEmpty) {
      throw const DocumentException(DocumentErrorCode.categoryNameRequired);
    }

    if (_isReservedName(normalizedName)) {
      throw const DocumentException(DocumentErrorCode.categoryNameConflict);
    }

    return trimmedName;
  }

  // ==========================================
  // CREATE CUSTOM CATEGORY
  // ==========================================

  Future<DocumentCategory> createCategory(String name) async {
    final trimmedName = _validateCategoryName(name);

    final normalizedName = DocumentCategory.normalizeName(trimmedName);

    if (await categoryExists(trimmedName)) {
      throw const DocumentException(DocumentErrorCode.categoryNameConflict);
    }

    // Generate an available ID without changing existing IDs.
    final baseId = 'custom_$normalizedName';

    var id = baseId;
    var suffix = 1;

    while (await getCategoryById(id) != null) {
      id = '${baseId}_${suffix++}';
    }

    final category = DocumentCategory(
      id: id,
      name: trimmedName,
      createdAt: DateTime.now(),
    );

    try {
      final result = await _db.insert(_table, category.toMap());

      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.categoryCreateFailed,
          technicalMessage: result.message,
        );
      }

      await _db.flush();
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.categoryCreateFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }

    debugPrint('Custom document category created.');

    return category;
  }

  // ==========================================
  // FETCH ALL PAGES
  // ==========================================

  Future<List<DocumentCategory>> _fetchAllPages(
    QueryResult<Map<String, dynamic>> page,
  ) async {
    final categories = <String, DocumentCategory>{};

    while (true) {
      if (page.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.categoryLoadFailed,
          technicalMessage: page.message,
        );
      }

      final previousCount = categories.length;

      for (final row in page.data) {
        final category = DocumentCategory.fromMap(row);

        categories[category.id] = category;
      }

      if (!page.hasMore) {
        break;
      }

      if (categories.length == previousCount) {
        throw const DocumentException(DocumentErrorCode.paginationFailed);
      }

      page = await page.next();

      if (!page.hasErrors &&
          page.data.isEmpty &&
          page.message.contains('Pagination executor not initialized')) {
        throw DocumentException(
          DocumentErrorCode.paginationFailed,
          technicalMessage: page.message,
        );
      }
    }

    final sorted = categories.values.toList();

    sorted.sort((a, b) => a.normalizedName.compareTo(b.normalizedName));

    return sorted;
  }

  // ==========================================
  // GET ALL CUSTOM CATEGORIES
  // ==========================================

  Future<List<DocumentCategory>> getAllCategories() async {
    final result = await _db.query(_table).limit(_pageSize);

    return _fetchAllPages(result);
  }

  // ==========================================
  // GET CATEGORY BY ID
  // ==========================================

  Future<DocumentCategory?> getCategoryById(String id) async {
    final result = await _db.query(_table).where('id', '=', id);

    if (result.hasErrors) {
      throw const DocumentException(DocumentErrorCode.categoryLoadFailed);
    }

    if (result.data.isEmpty) {
      return null;
    }

    return DocumentCategory.fromMap(result.data.first);
  }

  // ==========================================
  // CHECK DUPLICATE CATEGORY
  // ==========================================

  Future<bool> categoryExists(String name, {String? excludeId}) async {
    final normalizedName = DocumentCategory.normalizeName(name);

    final result = await _db
        .query(_table)
        .where('normalizedName', '=', normalizedName);

    if (result.hasErrors) {
      throw const DocumentException(DocumentErrorCode.categoryLookupFailed);
    }

    return result.data.any((row) => row['id'] != excludeId);
  }

  // ==========================================
  // REQUIRE CUSTOM CATEGORY
  // ==========================================

  Future<DocumentCategory> _requireCustomCategory(String id) async {
    final category = await getCategoryById(id);

    if (category == null) {
      throw const DocumentException(DocumentErrorCode.categoryNotFound);
    }

    if (_reservedNames.contains(category.normalizedName)) {
      throw const DocumentException(DocumentErrorCode.defaultCategoryProtected);
    }

    return category;
  }

  // ==========================================
  // GET ASSOCIATED DOCUMENT IDS
  // ==========================================

  Future<Set<String>> _getCategoryDocumentIds(String categoryName) async {
    var page = await _db
        .query(_documentsTable)
        .where('category', '=', categoryName)
        .limit(_pageSize);

    final documentIds = <String>{};

    while (true) {
      if (page.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.categoryLoadFailed,
          technicalMessage: page.message,
        );
      }

      final previousCount = documentIds.length;

      for (final row in page.data) {
        documentIds.add(row['id'] as String);
      }

      if (!page.hasMore) {
        break;
      }

      if (documentIds.length == previousCount) {
        throw const DocumentException(DocumentErrorCode.paginationFailed);
      }

      page = await page.next();

      if (!page.hasErrors &&
          page.data.isEmpty &&
          page.message.contains('Pagination executor not initialized')) {
        throw DocumentException(
          DocumentErrorCode.paginationFailed,
          technicalMessage: page.message,
        );
      }
    }

    return documentIds;
  }

  // ==========================================
  // COUNT ASSOCIATED DOCUMENTS
  // ==========================================

  Future<int> getCategoryDocumentCount(String categoryName) async {
    final documentIds = await _getCategoryDocumentIds(categoryName);

    return documentIds.length;
  }

  // ==========================================
  // REASSIGN ASSOCIATED DOCUMENTS
  // ==========================================

  Future<void> _reassignDocuments({
    required String oldCategory,
    required String newCategory,
  }) async {
    if (oldCategory == newCategory) {
      return;
    }

    final documentIds = await _getCategoryDocumentIds(oldCategory);

    final updatedAt = DateTime.now().toUtc().toIso8601String();

    for (final id in documentIds) {
      final result = await _db
          .update(_documentsTable, {
            'category': newCategory,
            'updatedAt': updatedAt,
          })
          .where('id', '=', id)
          .where('category', '=', oldCategory);

      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.categoryReassignmentFailed,
          technicalMessage: result.message,
        );
      }
    }

    await _db.flush();

    // Verify that no documents remain in the old category.
    final remaining = await getCategoryDocumentCount(oldCategory);

    if (remaining != 0) {
      throw const DocumentException(
        DocumentErrorCode.categoryReassignmentFailed,
      );
    }
  }

  // ==========================================
  // RENAME CUSTOM CATEGORY
  // ==========================================

  Future<void> renameCategory({
    required String id,
    required String newName,
  }) async {
    final category = await _requireCustomCategory(id);

    final trimmedName = _validateCategoryName(newName);

    final normalizedName = DocumentCategory.normalizeName(trimmedName);

    if (category.name == trimmedName) {
      return;
    }

    if (await categoryExists(trimmedName, excludeId: id)) {
      throw const DocumentException(DocumentErrorCode.categoryNameConflict);
    }

    try {
      // Reassign documents before changing the category record.
      await _reassignDocuments(
        oldCategory: category.name,
        newCategory: trimmedName,
      );

      final result = await _db
          .update(_table, {
            'name': trimmedName,
            'normalizedName': normalizedName,
          })
          .where('id', '=', id);

      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.categoryRenameIncomplete,
          technicalMessage: result.message,
        );
      }

      await _db.flush();
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.categoryRenameIncomplete,
        cause: error,
        stackTrace: stackTrace,
      );
    }

    debugPrint('Custom document category renamed.');
  }

  // ==========================================
  // DELETE CUSTOM CATEGORY
  // ==========================================

  Future<void> deleteCategory(String id) async {
    final category = await _requireCustomCategory(id);

    try {
      // Move associated documents to Other.
      await _reassignDocuments(
        oldCategory: category.name,
        newCategory: _fallbackCategory,
      );

      // Delete only the category record.
      final result = await _db.delete(_table).where('id', '=', id);

      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.categoryDeleteIncomplete,
          technicalMessage: result.message,
        );
      }

      await _db.flush();
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.categoryDeleteIncomplete,
        cause: error,
        stackTrace: stackTrace,
      );
    }

    debugPrint('Custom document category deleted.');
  }

  // ==========================================
  // WATCH CUSTOM CATEGORIES
  // ==========================================

  Stream<List<DocumentCategory>> watchCategories() {
    return _db.query(_table).watch().asyncMap((_) async {
      final categories = await getAllCategories();

      debugPrint(
        'Document category stream returned '
        '${categories.length} category(s).',
      );

      return categories;
    });
  }
}
