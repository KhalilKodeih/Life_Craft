import 'package:flutter/foundation.dart';
import 'package:tostore/tostore.dart';

import '../app_database.dart';
import '../../screens/tasks/models/task_category_model.dart';

class TaskCategoryRepository {
  TaskCategoryRepository({ToStore? database})
    : _db = database ?? AppDatabase.instance;

  final ToStore _db;
  static const int _pageSize = 500;

  static const _reservedNames = {
    'all',
    'work',
    'study',
    'health',
    'personal',
    'other',
    'الكل',
    'العمل',
    'الدراسة',
    'الصحة',
    'شخصي',
    'أخرى',
  };

  Future<TaskCategory> createCategory(String name) async {
    final trimmedName = name.trim();
    final normalizedName = TaskCategory.normalizeName(trimmedName);

    if (normalizedName.isEmpty) {
      throw ArgumentError('Category name cannot be empty.');
    }
    if (_reservedNames.contains(normalizedName)) {
      throw ArgumentError('This category name is reserved.');
    }
    if (await categoryExists(trimmedName)) {
      throw StateError('Category already exists.');
    }

    final category = TaskCategory(
      id: 'custom_$normalizedName',
      name: trimmedName,
      createdAt: DateTime.now(),
    );
    final result = await _db.insert('task_categories', category.toMap());
    if (result.hasErrors) {
      throw Exception(result.message);
    }
    await _db.flush();
    debugPrint('Custom category created: ${category.name}');
    return category;
  }

  Future<List<TaskCategory>> _fetchAllPages(
    QueryResult<Map<String, dynamic>> page,
  ) async {
    final categories = <String, TaskCategory>{};
    while (true) {
      if (page.hasErrors) {
        throw Exception(page.message);
      }
      final previousCount = categories.length;
      for (final row in page.data) {
        final category = TaskCategory.fromMap(row);
        categories[category.id] = category;
      }
      if (!page.hasMore) {
        break;
      }
      if (categories.length == previousCount) {
        throw StateError('Category pagination made no progress.');
      }
      page = await page.next();
      if (!page.hasErrors &&
          page.data.isEmpty &&
          page.message.contains('Pagination executor not initialized')) {
        throw StateError(page.message);
      }
    }
    final sorted = categories.values.toList();
    sorted.sort((a, b) => a.normalizedName.compareTo(b.normalizedName));
    return sorted;
  }

  Future<List<TaskCategory>> getAllCategories() async {
    final result = await _db.query('task_categories').limit(_pageSize);
    return _fetchAllPages(result);
  }

  Future<bool> categoryExists(String name) async {
    final normalizedName = TaskCategory.normalizeName(name);
    final result = await _db
        .query('task_categories')
        .where('normalizedName', '=', normalizedName);
    if (result.hasErrors) {
      throw Exception('Failed to check category name.');
    }
    return result.data.isNotEmpty;
  }

  Stream<List<TaskCategory>> watchCategories() {
    return _db.query('task_categories').watch().asyncMap((_) async {
      final categories = await getAllCategories();
      debugPrint('Category stream returned ${categories.length} category(s).');
      return categories;
    });
  }
}
