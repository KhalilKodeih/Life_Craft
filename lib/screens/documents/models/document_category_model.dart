class DocumentCategory {
  final String id;
  final String name;
  final DateTime createdAt;

  const DocumentCategory({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  static String normalizeName(String name) {
    return name.trim().toLowerCase();
  }

  String get normalizedName => normalizeName(name);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name.trim(),
      'normalizedName': normalizedName,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  factory DocumentCategory.fromMap(Map<String, dynamic> map) {
    final createdAt = map['createdAt'];

    return DocumentCategory(
      id: map['id'] as String,
      name: map['name'] as String,
      createdAt: createdAt is DateTime
          ? createdAt
          : DateTime.parse(createdAt as String),
    );
  }
}
