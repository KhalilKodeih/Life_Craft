import 'package:flutter/material.dart';

import '../../../core/exceptions/document_exception.dart';
import '../../../i18n/strings.g.dart';

class DocumentErrorLocalizer {
  DocumentErrorLocalizer._();

  // ==========================================
  // LOCALIZE USING BUILD CONTEXT
  // ==========================================

  static String localize(
    BuildContext context,
    Object error, {
    String? fallback,
  }) {
    return translate(Translations.of(context), error, fallback: fallback);
  }

  // ==========================================
  // LOCALIZE USING TRANSLATIONS
  // ==========================================

  static String translate(
    Translations translations,
    Object error, {
    String? fallback,
  }) {
    final t = translations.documents;

    if (error is! DocumentException) {
      return fallback ?? t.errors.generalError;
    }

    switch (error.code) {
      // ==========================================
      // CATEGORY VALIDATION
      // ==========================================

      case DocumentErrorCode.categoryNameRequired:
        return t.validation.categoryNameRequired;

      case DocumentErrorCode.categoryNameConflict:
        return t.validation.categoryNameConflict;

      case DocumentErrorCode.categoryNameUnchanged:
        return t.validation.categoryNameUnchanged;

      case DocumentErrorCode.categoryNotFound:
        return t.validation.categoryNotFound;

      case DocumentErrorCode.defaultCategoryProtected:
        return t.categoryManagement.defaultCategoryProtected;

      // ==========================================
      // CATEGORY OPERATIONS
      // ==========================================

      case DocumentErrorCode.categoryLoadFailed:
      case DocumentErrorCode.categoryLookupFailed:
        return t.categoryManagement.loadError;

      case DocumentErrorCode.categoryCreateFailed:
        return t.categoryManagement.createError;

      case DocumentErrorCode.categoryRenameFailed:
        return t.categoryManagement.renameError;

      case DocumentErrorCode.categoryDeleteFailed:
        return t.categoryManagement.deleteError;

      case DocumentErrorCode.categoryReassignmentFailed:
        return t.categoryManagement.operationError;

      case DocumentErrorCode.categoryRenameIncomplete:
        return '${t.categoryManagement.renameError}\n'
            '${t.categoryManagement.renameRetry}';

      case DocumentErrorCode.categoryDeleteIncomplete:
        return '${t.categoryManagement.deleteError}\n'
            '${t.categoryManagement.operationError}';

      // ==========================================
      // DOCUMENT VALIDATION
      // ==========================================

      case DocumentErrorCode.documentIdRequired:
        return fallback ?? t.errors.generalError;

      case DocumentErrorCode.titleRequired:
        return t.validation.titleRequired;

      case DocumentErrorCode.categoryRequired:
        return t.validation.categoryRequired;

      case DocumentErrorCode.fileRequired:
        return t.validation.fileRequired;

      case DocumentErrorCode.expiryDateRequired:
        return t.validation.expiryDateRequired;

      case DocumentErrorCode.invalidExpiryDate:
        return t.validation.invalidExpiryDate;

      case DocumentErrorCode.invalidIssueDate:
        return t.validation.invalidIssueDate;

      // ==========================================
      // FILE VALIDATION
      // ==========================================

      case DocumentErrorCode.unsupportedFileType:
        return t.validation.unsupportedFileType;

      case DocumentErrorCode.emptyFile:
        return t.validation.emptyFile;

      case DocumentErrorCode.fileTooLarge:
        return t.validation.fileTooLarge;

      case DocumentErrorCode.fileNotFound:
      case DocumentErrorCode.invalidFileReference:
        return t.errors.fileAccessError;

      // ==========================================
      // DOCUMENT OPERATIONS
      // ==========================================

      case DocumentErrorCode.documentNotFound:
        return fallback ?? t.errors.generalError;

      case DocumentErrorCode.duplicateDocumentId:
        return t.errors.saveError;

      case DocumentErrorCode.documentLoadFailed:
        return t.errors.loadError;

      case DocumentErrorCode.documentSaveFailed:
        return t.errors.saveError;

      case DocumentErrorCode.documentUpdateFailed:
        return t.errors.updateError;

      case DocumentErrorCode.documentDeleteFailed:
        return t.errors.deleteError;

      // ==========================================
      // UNCERTAIN DATABASE OPERATIONS
      // ==========================================

      case DocumentErrorCode.documentSaveUncertain:
        return t.errors.saveUncertain;

      case DocumentErrorCode.documentUpdateUncertain:
        return t.errors.updateUncertain;

      case DocumentErrorCode.documentDeleteUncertain:
        return t.errors.deleteError;

      // ==========================================
      // FILE REFERENCES
      // ==========================================

      case DocumentErrorCode.fileReferenceCheckFailed:
        return fallback ?? t.errors.generalError;

      case DocumentErrorCode.fileAlreadyRegistered:
        return t.errors.saveError;

      // ==========================================
      // STORAGE OPERATIONS
      // ==========================================

      case DocumentErrorCode.filePickFailed:
        return t.errors.filePickError;

      case DocumentErrorCode.cameraFailed:
        return t.errors.cameraError;

      case DocumentErrorCode.fileAccessFailed:
      case DocumentErrorCode.storageAccessFailed:
      case DocumentErrorCode.fileCopyFailed:
        return t.errors.fileAccessError;

      case DocumentErrorCode.fileOpenFailed:
        return t.errors.openError;

      case DocumentErrorCode.fileDeleteFailed:
        return t.errors.fileRemoveError;

      case DocumentErrorCode.fileCleanupFailed:
        return t.errors.cleanupError;

      case DocumentErrorCode.storageUsageFailed:
        return fallback ?? t.errors.generalError;

      // ==========================================
      // DOCUMENT RENEWAL
      // ==========================================

      case DocumentErrorCode.originalDocumentNotFound:
        return fallback ?? t.errors.generalError;

      case DocumentErrorCode.renewalRequiresNewId:
        return t.errors.saveError;

      case DocumentErrorCode.renewalRequiresNewFile:
        return t.errors.saveError;

      case DocumentErrorCode.renewalIncomplete:
        return t.renewal.previousRemovalError;

      // ==========================================
      // DATABASE AND UNKNOWN ERRORS
      // ==========================================

      case DocumentErrorCode.paginationFailed:
        return fallback ?? t.errors.loadError;

      case DocumentErrorCode.databaseOperationFailed:
      case DocumentErrorCode.databaseFlushFailed:
      case DocumentErrorCode.unknown:
        return fallback ?? t.errors.generalError;
    }
  }
}
