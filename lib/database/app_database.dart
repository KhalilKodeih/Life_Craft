import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tostore/tostore.dart';

import 'schemas/growth_schema.dart';
import 'schemas/task_schema.dart';
import 'schemas/task_category_schema.dart';

import 'schemas/document_schema.dart';
import 'schemas/document_category_schema.dart';

class AppDatabase {
  AppDatabase._();

  static late final ToStore _database;

  static ToStore get instance => _database;

  static Future<void> initialize() async {
    String? databasePath;

    if (!kIsWeb) {
      final directory = await getApplicationDocumentsDirectory();
      databasePath = directory.path;
    }

    debugPrint('========== DATABASE INITIALIZATION ==========');
    debugPrint('Platform: ${kIsWeb ? "Web" : defaultTargetPlatform.name}');
    debugPrint('Database path: ${databasePath ?? "Browser storage"}');
    debugPrint('Database name: lifecraft_db');

    _database = await ToStore.open(
      dbPath: databasePath,
      dbName: 'lifecraft_db',
      schemas: [
        taskSchema,
        taskCategorySchema,
        documentSchema,
        documentCategorySchema,
        growthSchema,
      ],
    );

    debugPrint('LifeCraft database initialized successfully.');
    debugPrint('========== DATABASE INITIALIZED ==========');
  }
}
