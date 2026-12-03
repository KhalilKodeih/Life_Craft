import 'package:tostore/tostore.dart';

import '../app_database.dart';
import '../../services/notification_service.dart';
import '../../core/exceptions/document_exception.dart';
import '../../screens/documents/models/document_model.dart';
import '../../services/document_storage_service.dart';

class DocumentRepository {
  DocumentRepository({
    ToStore? database,
    DocumentStorageService? storageService,
  }) : _db = database ?? AppDatabase.instance,
       _storageService = storageService ?? DocumentStorageService();

  final ToStore _db;
  final DocumentStorageService _storageService;

  static const int _pageSize = 500;
  static const String _table = 'documents';

  Future<void> _flushDatabase(DocumentErrorCode errorCode) async {
    try {
      await _db.flush();
    } catch (error, stackTrace) {
      throw DocumentException(errorCode, cause: error, stackTrace: stackTrace);
    }
  }

  // ==========================================
  // FETCH ALL PAGES
  // ==========================================

  Future<List<Document>> _fetchAllPages(
    QueryResult<Map<String, dynamic>> page,
  ) async {
    final documents = <String, Document>{};

    try {
      while (true) {
        if (page.hasErrors) {
          throw DocumentException(
            DocumentErrorCode.documentLoadFailed,
            technicalMessage: page.message,
          );
        }

        final previousCount = documents.length;

        for (final row in page.data) {
          final document = Document.fromMap(row);

          documents[document.id] = document;
        }

        if (!page.hasMore) break;

        if (documents.length == previousCount) {
          throw const DocumentException(
            DocumentErrorCode.paginationFailed,
            technicalMessage: 'Document pagination made no progress.',
          );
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

      return documents.values.toList();
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.documentLoadFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // VALIDATE DOCUMENT
  // ==========================================

  void _validateDocument(Document document) {
    if (document.id.trim().isEmpty) {
      throw const DocumentException(DocumentErrorCode.documentIdRequired);
    }

    if (document.title.trim().isEmpty) {
      throw const DocumentException(DocumentErrorCode.titleRequired);
    }

    if (document.category.trim().isEmpty) {
      throw const DocumentException(DocumentErrorCode.categoryRequired);
    }

    if (document.fileSize <= 0) {
      throw const DocumentException(DocumentErrorCode.emptyFile);
    }

    if (document.fileSize > DocumentStorageService.maxFileSize) {
      throw const DocumentException(DocumentErrorCode.fileTooLarge);
    }

    if (!DocumentStorageService.allowedExtensions.contains(
      document.fileType.toLowerCase(),
    )) {
      throw const DocumentException(DocumentErrorCode.unsupportedFileType);
    }

    final issueDate = document.issueDate;
    final expiryDate = document.expiryDate;

    if (issueDate != null && expiryDate != null) {
      final issue = DateTime.utc(
        issueDate.year,
        issueDate.month,
        issueDate.day,
      );

      final expiry = DateTime.utc(
        expiryDate.year,
        expiryDate.month,
        expiryDate.day,
      );

      if (expiry.isBefore(issue)) {
        throw const DocumentException(DocumentErrorCode.invalidExpiryDate);
      }
    }
  }

  // ==========================================
  // SORT DOCUMENTS
  // ==========================================

  List<Document> _sortDocuments(List<Document> documents) {
    documents.sort((a, b) {
      final urgencyComparison = a.urgencyRank.compareTo(b.urgencyRank);

      if (urgencyComparison != 0) {
        return urgencyComparison;
      }

      final aExpiry = a.expiryDate;
      final bExpiry = b.expiryDate;

      if (aExpiry != null && bExpiry != null) {
        final expiryComparison = aExpiry.compareTo(bExpiry);

        if (expiryComparison != 0) {
          return expiryComparison;
        }
      }

      final createdComparison = b.createdAt.compareTo(a.createdAt);

      if (createdComparison != 0) {
        return createdComparison;
      }

      return a.id.compareTo(b.id);
    });

    return documents;
  }

  // ==========================================
  // INSERT DOCUMENT
  // ==========================================

  Future<void> insertDocument(Document document) async {
    _validateDocument(document);
    try {
      if (!await _storageService.documentExists(document.filePath)) {
        throw const DocumentException(DocumentErrorCode.fileNotFound);
      }
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.fileAccessFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
    if (await getDocumentById(document.id) != null) {
      throw const DocumentException(DocumentErrorCode.duplicateDocumentId);
    }
    if (await _isFileReferenced(document.filePath)) {
      throw const DocumentException(DocumentErrorCode.fileAlreadyRegistered);
    }
    final data = document.toMap();
    try {
      final result = await _db.insert(_table, data);
      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.documentSaveUncertain,
          technicalMessage: result.message,
        );
      }
      await _flushDatabase(DocumentErrorCode.documentSaveUncertain);
      await NotificationService.instance.refresh();
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.documentSaveUncertain,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // GET ALL DOCUMENTS
  // ==========================================

  Future<List<Document>> getAllDocuments() async {
    try {
      final result = await _db.query(_table).limit(_pageSize);

      final documents = await _fetchAllPages(result);

      return _sortDocuments(documents);
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.documentLoadFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // GET DOCUMENT BY ID
  // ==========================================

  Future<Document?> getDocumentById(String id) async {
    try {
      final result = await _db.query(_table).where('id', '=', id);

      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.documentLoadFailed,
          technicalMessage: result.message,
        );
      }

      if (result.data.isEmpty) {
        return null;
      }

      return Document.fromMap(result.data.first);
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.documentLoadFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // UPDATE DOCUMENT DETAILS
  // ==========================================

  Future<void> updateDocumentDetails(Document document) async {
    _validateDocument(document);
    final existing = await getDocumentById(document.id);
    if (existing == null) {
      throw const DocumentException(DocumentErrorCode.documentNotFound);
    }
    final data = document.toMap();
    // Protect immutable and file-related fields.
    data.remove('id');
    data.remove('createdAt');
    data.remove('filePath');
    data.remove('fileName');
    data.remove('fileType');
    data.remove('fileSize');
    data['updatedAt'] = DateTime.now().toUtc().toIso8601String();
    try {
      final result = await _db
          .update(_table, data)
          .where('id', '=', document.id);
      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.documentUpdateUncertain,
          technicalMessage: result.message,
        );
      }
      await _flushDatabase(DocumentErrorCode.documentUpdateUncertain);
      await NotificationService.instance.refresh();
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.documentUpdateUncertain,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // OPEN DOCUMENT
  // ==========================================

  Future<void> openDocument(String id) async {
    final document = await getDocumentById(id);
    if (document == null) {
      throw const DocumentException(DocumentErrorCode.documentNotFound);
    }
    try {
      await _storageService.openDocument(document.filePath);
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.fileOpenFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // CHECK WHETHER FILE IS REFERENCED
  // ==========================================

  Future<bool> _isFileReferenced(String filePath) async {
    try {
      final result = await _db.query(_table).where('filePath', '=', filePath);
      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.fileReferenceCheckFailed,
          technicalMessage: result.message,
        );
      }
      return result.data.isNotEmpty;
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.fileReferenceCheckFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // DISCARD UNSAVED FILE
  // ==========================================

  Future<void> discardUnsavedFile(String filePath) async {
    await _flushDatabase(DocumentErrorCode.databaseFlushFailed);

    if (await _isFileReferenced(filePath)) {
      return;
    }

    try {
      await _storageService.deleteDocument(filePath);
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.fileCleanupFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // DELETE DOCUMENT
  // ==========================================

  Future<void> deleteDocument(String id) async {
    final document = await getDocumentById(id);
    if (document == null) {
      await _flushDatabase(DocumentErrorCode.documentDeleteUncertain);
      await NotificationService.instance.refresh();
      return;
    }
    // Remove metadata before deleting the physical file.
    try {
      final result = await _db.delete(_table).where('id', '=', id);
      if (result.hasErrors) {
        throw DocumentException(
          DocumentErrorCode.documentDeleteUncertain,
          technicalMessage: result.message,
        );
      }
      await _flushDatabase(DocumentErrorCode.documentDeleteUncertain);
      await NotificationService.instance.refresh();
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.documentDeleteUncertain,
        cause: error,
        stackTrace: stackTrace,
      );
    }
    // Metadata is flushed; cleanup remains reference-aware.
    try {
      await discardUnsavedFile(document.filePath);
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.fileCleanupFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // RENEW DOCUMENT
  // ==========================================

  Future<void> renewDocument({
    required String oldDocumentId,
    required Document renewedDocument,
  }) async {
    final oldDocument = await getDocumentById(oldDocumentId);
    if (oldDocument == null) {
      throw const DocumentException(DocumentErrorCode.originalDocumentNotFound);
    }
    if (renewedDocument.id == oldDocumentId) {
      throw const DocumentException(DocumentErrorCode.renewalRequiresNewId);
    }
    if (renewedDocument.filePath == oldDocument.filePath) {
      throw const DocumentException(DocumentErrorCode.renewalRequiresNewFile);
    }
    // Save the replacement before removing the original.
    await insertDocument(renewedDocument);
    try {
      await deleteDocument(oldDocumentId);
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.renewalIncomplete,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // GET TOTAL STORAGE USAGE
  // ==========================================

  Future<int> getTotalStorageUsage() async {
    try {
      return await _storageService.getTotalStorageUsage();
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(
        DocumentErrorCode.storageUsageFailed,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  // ==========================================
  // WATCH DOCUMENTS
  // ==========================================

  Stream<List<Document>> watchDocuments() {
    return _db.query(_table).watch().asyncMap((_) async {
      return getAllDocuments();
    });
  }
}
