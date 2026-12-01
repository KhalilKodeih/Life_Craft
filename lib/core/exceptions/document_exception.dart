// ==========================================
// DOCUMENT ERROR CODES
// ==========================================

enum DocumentErrorCode {
  // Category validation
  categoryNameRequired,
  categoryNameConflict,
  categoryNameUnchanged,
  categoryNotFound,
  defaultCategoryProtected,

  // Category operations
  categoryLoadFailed,
  categoryLookupFailed,
  categoryCreateFailed,
  categoryRenameFailed,
  categoryDeleteFailed,
  categoryReassignmentFailed,
  categoryRenameIncomplete,
  categoryDeleteIncomplete,

  // Document validation
  documentIdRequired,
  titleRequired,
  categoryRequired,
  fileRequired,
  expiryDateRequired,
  invalidExpiryDate,
  invalidIssueDate,

  // File validation
  unsupportedFileType,
  emptyFile,
  fileTooLarge,
  fileNotFound,
  invalidFileReference,

  // Document operations
  documentNotFound,
  duplicateDocumentId,
  documentLoadFailed,
  documentSaveFailed,
  documentUpdateFailed,
  documentDeleteFailed,
  documentSaveUncertain,
  documentUpdateUncertain,
  documentDeleteUncertain,

  // File ownership and references
  fileReferenceCheckFailed,
  fileAlreadyRegistered,

  // File storage operations
  filePickFailed,
  cameraFailed,
  fileAccessFailed,
  storageAccessFailed,
  fileCopyFailed,
  fileOpenFailed,
  fileDeleteFailed,
  fileCleanupFailed,
  storageUsageFailed,

  // Document renewal
  originalDocumentNotFound,
  renewalRequiresNewId,
  renewalRequiresNewFile,
  renewalIncomplete,

  // Database operations
  paginationFailed,
  databaseOperationFailed,
  databaseFlushFailed,

  // Fallback
  unknown,
}

// ==========================================
// STRUCTURED DOCUMENT EXCEPTION
// ==========================================

class DocumentException implements Exception {
  const DocumentException(
    this.code, {
    this.technicalMessage,
    this.cause,
    this.stackTrace,
    this.cleanupCause,
    this.cleanupStackTrace,
  });

  // Language-independent error identifier.
  final DocumentErrorCode code;

  // Optional technical details for debugging.
  final String? technicalMessage;

  // Original exception that caused the failure.
  final Object? cause;

  // Stack trace associated with the original failure.
  final StackTrace? stackTrace;

  // Secondary exception if cleanup also failed.
  final Object? cleanupCause;

  // Stack trace associated with the cleanup failure.
  final StackTrace? cleanupStackTrace;

  // ==========================================
  // CLEANUP FAILURE STATUS
  // ==========================================

  bool get hasCleanupFailure => cleanupCause != null;

  // ==========================================
  // TECHNICAL REPRESENTATION
  // ==========================================

  @override
  String toString() {
    return 'DocumentException(${code.name})';
  }
}
