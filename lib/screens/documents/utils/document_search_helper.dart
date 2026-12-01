import '../models/document_model.dart';

class DocumentSearchHelper {
  const DocumentSearchHelper._();

  // ==========================================
  // NORMALIZE SEARCH TEXT
  // ==========================================

  static String normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '')
        .replaceAll(RegExp(r'[أإآٱ]'), 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('\u0640', '')
        .replaceAllMapped(RegExp(r'[٠-٩۰-۹]'), (match) {
          final code = match.group(0)!.codeUnitAt(0);

          final digit = code >= 0x06F0 ? code - 0x06F0 : code - 0x0660;

          return digit.toString();
        })
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  // ==========================================
  // EXTRACT SEARCH TERMS
  // ==========================================

  static List<String> getSearchTerms(String query) {
    final normalizedQuery = normalize(query);

    if (normalizedQuery.isEmpty) {
      return const [];
    }

    return normalizedQuery
        .split(' ')
        .where((term) => term.isNotEmpty)
        .toSet()
        .toList();
  }

  // ==========================================
  // BUILD SEARCHABLE DOCUMENT CONTENT
  // ==========================================

  static String _buildSearchableContent(
    Document document, {
    String Function(String category)? categoryLocalizer,
  }) {
    final localizedCategory =
        categoryLocalizer?.call(document.category) ?? document.category;

    return normalize(
      [
        document.title,
        document.category,
        localizedCategory,
        document.fileName,
        document.fileType,
        document.documentNumber ?? '',
      ].join(' '),
    );
  }

  // ==========================================
  // MATCH SINGLE DOCUMENT
  // ==========================================

  static bool matches(
    Document document,
    String query, {
    String Function(String category)? categoryLocalizer,
  }) {
    final terms = getSearchTerms(query);

    return matchesTerms(document, terms, categoryLocalizer: categoryLocalizer);
  }

  // ==========================================
  // MATCH PREPROCESSED SEARCH TERMS
  // ==========================================

  static bool matchesTerms(
    Document document,
    List<String> terms, {
    String Function(String category)? categoryLocalizer,
  }) {
    if (terms.isEmpty) {
      return true;
    }

    final searchableContent = _buildSearchableContent(
      document,
      categoryLocalizer: categoryLocalizer,
    );

    return terms.every((term) => searchableContent.contains(term));
  }

  // ==========================================
  // SEARCH DOCUMENT COLLECTION
  // ==========================================

  static List<Document> search(
    List<Document> documents,
    String query, {
    String Function(String category)? categoryLocalizer,
  }) {
    final terms = getSearchTerms(query);

    if (terms.isEmpty) {
      return List<Document>.of(documents);
    }

    return documents
        .where(
          (document) => matchesTerms(
            document,
            terms,
            categoryLocalizer: categoryLocalizer,
          ),
        )
        .toList();
  }
}
