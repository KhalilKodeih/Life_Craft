class TaskCategory {
  final String id;
  final String name;
  final DateTime createdAt;

  const TaskCategory({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  // ==========================================
  // CATEGORY NORMALIZATION
  // ==========================================

  static String normalizeName(String value) {
    return value.trim().toLowerCase();
  }

  String get normalizedName => normalizeName(name);

  // ==========================================
  // DATABASE SERIALIZATION
  // ==========================================

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name.trim(),
      'normalizedName': normalizedName,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  static DateTime _parseCreatedAt(dynamic value) {
    if (value is DateTime) {
      return value;
    }

    if (value is String) {
      return DateTime.parse(value);
    }

    throw FormatException('Unsupported createdAt value: $value');
  }

  factory TaskCategory.fromMap(Map<String, dynamic> map) {
    return TaskCategory(
      id: map['id'] as String,
      name: map['name'] as String,
      createdAt: _parseCreatedAt(map['createdAt']),
    );
  }
}
