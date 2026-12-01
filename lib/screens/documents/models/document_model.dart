enum DocumentStatus { valid, expiring, expired, noExpiry }

class Document {
  final String id;
  final String title;
  final String category;

  // File information
  final String filePath;
  final String fileName;
  final String fileType;
  final int fileSize;

  // Optional document information
  final String? documentNumber;
  final DateTime? issueDate;
  final DateTime? expiryDate;

  // Reminder settings
  final bool reminderEnabled;

  // Record timestamps
  final DateTime createdAt;
  final DateTime updatedAt;

  const Document({
    required this.id,
    required this.title,
    required this.category,
    required this.filePath,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    this.documentNumber,
    this.issueDate,
    this.expiryDate,
    this.reminderEnabled = true,
    required this.createdAt,
    required this.updatedAt,
  });

  // ==========================================
  // EXPIRATION LOGIC
  // ==========================================

  bool get hasExpiry => expiryDate != null;

  int? get daysUntilExpiry {
    final expiry = expiryDate;

    if (expiry == null) return null;

    final now = DateTime.now();

    final today = DateTime.utc(now.year, now.month, now.day);

    final expiration = DateTime.utc(expiry.year, expiry.month, expiry.day);

    return expiration.difference(today).inDays;
  }

  DocumentStatus get status {
    final days = daysUntilExpiry;

    if (days == null) {
      return DocumentStatus.noExpiry;
    }

    if (days < 0) {
      return DocumentStatus.expired;
    }

    if (days <= 30) {
      return DocumentStatus.expiring;
    }

    return DocumentStatus.valid;
  }

  bool get isExpired => status == DocumentStatus.expired;

  bool get isExpiring => status == DocumentStatus.expiring;

  bool get isValid => status == DocumentStatus.valid;

  bool get hasActiveReminders => hasExpiry && reminderEnabled && !isExpired;

  // ==========================================
  // SORTING LOGIC
  // ==========================================

  int get urgencyRank {
    switch (status) {
      case DocumentStatus.expired:
        return 0;
      case DocumentStatus.expiring:
        return 1;
      case DocumentStatus.valid:
        return 2;
      case DocumentStatus.noExpiry:
        return 3;
    }
  }

  // ==========================================
  // DOCUMENT NUMBER MASKING
  // ==========================================

  String? get maskedDocumentNumber {
    final number = documentNumber?.trim();

    if (number == null || number.isEmpty) {
      return null;
    }

    if (number.length <= 4) {
      return List.filled(number.length, '•').join();
    }

    final visiblePart = number.substring(number.length - 4);

    final maskedPart = List.filled(number.length - 4, '•').join();

    return '$maskedPart$visiblePart';
  }

  // ==========================================
  // FILE SIZE
  // ==========================================

  double get fileSizeInMB => fileSize / (1024 * 1024);

  // ==========================================
  // DATABASE SERIALIZATION
  // ==========================================

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'filePath': filePath,
      'fileName': fileName,
      'fileType': fileType,
      'fileSize': fileSize,
      'documentNumber': documentNumber,
      'issueDate': _dateToString(issueDate),
      'expiryDate': _dateToString(expiryDate),
      'reminderEnabled': reminderEnabled,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  // Preserve calendar dates without timezone shifts.
  static String? _dateToString(DateTime? date) {
    if (date == null) return null;

    return DateTime.utc(date.year, date.month, date.day).toIso8601String();
  }

  // Parse dates returned by ToStore.
  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;

    if (value is DateTime) return value;

    if (value is String) {
      return DateTime.parse(value);
    }

    throw FormatException('Unsupported date value: $value');
  }

  // ==========================================
  // DATABASE DESERIALIZATION
  // ==========================================

  factory Document.fromMap(Map<String, dynamic> map) {
    return Document(
      id: map['id'] as String,
      title: map['title'] as String,
      category: map['category'] as String,
      filePath: map['filePath'] as String,
      fileName: map['fileName'] as String,
      fileType: map['fileType'] as String,
      fileSize: (map['fileSize'] as num).toInt(),
      documentNumber: map['documentNumber'] as String?,
      issueDate: _parseDate(map['issueDate']),
      expiryDate: _parseDate(map['expiryDate']),
      reminderEnabled: map['reminderEnabled'] as bool? ?? true,
      createdAt: _parseDate(map['createdAt'])!,
      updatedAt: _parseDate(map['updatedAt'])!,
    );
  }
}
