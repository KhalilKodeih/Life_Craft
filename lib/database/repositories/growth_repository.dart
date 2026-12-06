import 'dart:convert';

import '../../screens/growth/models/growth_data.dart';
import '../app_database.dart';

/// Stores the dashboard as a single local record, including habit history.
class GrowthRepository {
  GrowthRepository._();

  static final instance = GrowthRepository._();
  static const _table = 'growth';
  static const _id = 'dashboard';

  // A new visit to the tab must wait for any save from the previous visit.
  Future<void> _pendingWrite = Future<void>.value();

  Future<GrowthData> load() async {
    await _pendingWrite;
    final row = await _read();
    if (row == null) return const GrowthData();
    return GrowthData.fromJson(
      jsonDecode(row['payload'] as String) as Map<String, dynamic>,
    );
  }

  Future<void> save(GrowthData data) {
    final write = _pendingWrite.then((_) => _write(data));
    _pendingWrite = write.then<void>((_) {}, onError: (Object _) {});
    return write;
  }

  Future<Map<String, dynamic>?> _read() async {
    final result = await AppDatabase.instance
        .query(_table)
        .where('id', '=', _id);
    if (result.hasErrors) throw StateError(result.message);
    return result.data.isEmpty ? null : result.data.first;
  }

  Future<void> _write(GrowthData data) async {
    final database = AppDatabase.instance;
    final payload = {'payload': jsonEncode(data.toJson())};
    final existing = await _read();
    if (existing == null) {
      final result = await database.insert(_table, {'id': _id, ...payload});
      if (result.hasErrors) throw StateError(result.message);
    } else {
      final result = await database
          .update(_table, payload)
          .where('id', '=', _id);
      if (result.hasErrors) throw StateError(result.message);
    }
    await database.flush();
  }
}
