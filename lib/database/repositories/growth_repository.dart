import 'dart:convert';

import 'package:tostore/tostore.dart';

import '../../screens/growth/models/growth_data.dart';
import '../../services/notification_service.dart';
import '../app_database.dart';

class GrowthRepository {
  GrowthRepository._();

  static final instance = GrowthRepository._();

  static const _table = 'growth';
  static const _id = 'dashboard';
  static const _archivedTasksId = 'completed_tasks';

  // Wait for pending saves before loading the dashboard again.
  Future<void> _pendingWrite = Future<void>.value();

  Future<GrowthData> load() async {
    await _pendingWrite;
    final row = await _read();
    if (row == null) return const GrowthData();

    final json = jsonDecode(row['payload'] as String) as Map<String, dynamic>;
    final growth = GrowthData.fromJson(json);
    if (!_hasMissingItemIds(json)) return growth;

    final migration = _pendingWrite.then((_) async {
      final latestRow = await _read();
      if (latestRow == null) {
        await _writeRecord(AppDatabase.instance, _id, growth.toJson());
        return growth;
      }

      final latestJson =
          jsonDecode(latestRow['payload'] as String) as Map<String, dynamic>;
      final latestGrowth = GrowthData.fromJson(latestJson);
      if (_hasMissingItemIds(latestJson)) {
        await _writeRecord(AppDatabase.instance, _id, latestGrowth.toJson());
      }
      return latestGrowth;
    });
    _pendingWrite = migration.then<void>((_) {}, onError: (Object _) {});
    return migration;
  }

  bool _hasMissingItemIds(Map<String, dynamic> json) {
    for (final section in ['habits', 'targets']) {
      final items = json[section] as List<dynamic>;
      if (items.any((item) {
        final id = (item as Map<String, dynamic>)['id'];
        return id is! String || id.isEmpty;
      })) {
        return true;
      }
    }
    return false;
  }

  Future<void> save(GrowthData data) {
    final write = _pendingWrite.then((_) => _write(data));
    _pendingWrite = write.then<void>((_) {}, onError: (Object _) {});
    return write.then((_) => NotificationService.instance.refresh());
  }

  Future<Set<String>> archivedTaskIds() =>
      _readArchivedTasks(AppDatabase.instance);

  Future<Set<String>> _readArchivedTasks(ToStore database) async {
    final row = await _read(database: database, id: _archivedTasksId);
    if (row == null) return {};

    return (jsonDecode(row['payload'] as String) as List<dynamic>)
        .cast<String>()
        .toSet();
  }

  Future<void> preserveTaskProgress(ToStore database, String taskId) {
    final write = _pendingWrite.then((_) async {
      final dashboard = await _read(database: database);
      if (dashboard == null) return;

      final growth = GrowthData.fromJson(
        jsonDecode(dashboard['payload'] as String) as Map<String, dynamic>,
      );

      if (!growth.targets.any((target) => target.taskIds.contains(taskId))) {
        return;
      }

      final archived = await _readArchivedTasks(database);
      if (!archived.add(taskId)) return;

      await _writeRecord(database, _archivedTasksId, archived.toList());
    });

    _pendingWrite = write.then<void>((_) {}, onError: (Object _) {});
    return write;
  }

  Future<Map<String, dynamic>?> _read({
    ToStore? database,
    String id = _id,
  }) async {
    final result = await (database ?? AppDatabase.instance)
        .query(_table)
        .where('id', '=', id);

    if (result.hasErrors) throw StateError(result.message);
    return result.data.isEmpty ? null : result.data.first;
  }

  Future<void> _write(GrowthData data) =>
      _writeRecord(AppDatabase.instance, _id, data.toJson());

  Future<void> _writeRecord(ToStore database, String id, Object value) async {
    final payload = {'payload': jsonEncode(value)};
    final existing = await _read(database: database, id: id);

    if (existing == null) {
      final result = await database.insert(_table, {'id': id, ...payload});
      if (result.hasErrors) throw StateError(result.message);
    } else {
      final result = await database
          .update(_table, payload)
          .where('id', '=', id);
      if (result.hasErrors) throw StateError(result.message);
    }

    await database.flush();
  }
}
