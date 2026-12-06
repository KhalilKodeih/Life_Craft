import 'package:flutter/foundation.dart';
import 'package:tostore/tostore.dart';

import '../app_database.dart';
import 'growth_repository.dart';
import '../../services/notification_service.dart';
import '../../screens/tasks/models/task_model.dart';

class TaskRepository {
  TaskRepository({ToStore? database, this._beforeConditionalDelete})
    : _db = database ?? AppDatabase.instance;
  final Future<void> Function(String id)? _beforeConditionalDelete;
  final ToStore _db;
  static const int _pageSize = 500;

  Future<List<Task>> _fetchAllPages(
    QueryResult<Map<String, dynamic>> page,
  ) async {
    final tasks = <String, Task>{};
    while (true) {
      if (page.hasErrors) throw Exception(page.message);
      final previousCount = tasks.length;
      for (final row in page.data) {
        final task = Task.fromMap(row);
        tasks[task.id] = task;
      }
      if (!page.hasMore) break;
      if (tasks.length == previousCount) {
        throw StateError('Task pagination made no progress.');
      }
      page = await page.next();
      if (!page.hasErrors &&
          page.data.isEmpty &&
          page.message.contains('Pagination executor not initialized')) {
        throw StateError(page.message);
      }
    }
    return tasks.values.toList();
  }

  Future<void> insertTask(Task task) async {
    final result = await _db.insert('tasks', task.toMap());
    if (result.hasErrors) throw Exception(result.message);
    await _db.flush();
    await NotificationService.instance.refresh();
    debugPrint('Task inserted and database flushed: ${task.id}');
  }

  Future<List<Task>> getAllTasks() async {
    final result = await _db.query('tasks').limit(_pageSize);
    final tasks = await _fetchAllPages(result);
    debugPrint('Database query returned ${tasks.length} task(s).');
    return tasks;
  }

  Future<void> updateTask(Task task) async {
    final data = task.toMap();
    data.remove('id');
    final result = await _db.update('tasks', data).where('id', '=', task.id);
    if (result.hasErrors) throw Exception(result.message);
    await _db.flush();
    await NotificationService.instance.refresh();
    debugPrint('Task updated and database flushed: ${task.id}');
  }

  Future<void> updateTaskDetails(Task task) async {
    final data = task.toMap();
    data.remove('id');
    data.remove('isCompleted');
    data.remove('completedAt');
    final result = await _db.update('tasks', data).where('id', '=', task.id);
    if (result.hasErrors) throw Exception(result.message);
    await _db.flush();
    await NotificationService.instance.refresh();
    debugPrint('Task details updated and database flushed: ${task.id}');
  }

  Future<void> deleteTask(String id) async {
    final result = await _db.delete('tasks').where('id', '=', id);
    if (result.hasErrors) throw Exception(result.message);
    await _db.flush();
    await NotificationService.instance.refresh();
    debugPrint('Task deleted and database flushed: $id');
  }

  Future<Task?> getTaskById(String id) async {
    final result = await _db.query('tasks').where('id', '=', id);
    if (result.hasErrors) throw Exception('Failed to retrieve task.');
    if (result.data.isEmpty) return null;
    return Task.fromMap(result.data.first);
  }

  Future<void> toggleTaskCompletion(String id) async {
    final task = await getTaskById(id);
    if (task == null) throw Exception('Task not found.');
    task.toggleCompletion();
    final result = await _db
        .update('tasks', {
          'isCompleted': task.isCompleted,
          'completedAt': task.completedAt?.toUtc().toIso8601String(),
        })
        .where('id', '=', id);
    if (result.hasErrors) throw Exception(result.message);
    await _db.flush();
    await NotificationService.instance.refresh();
    debugPrint(
      'Task completion updated: ${task.id}, completed: ${task.isCompleted}, completedAt: ${task.completedAt}',
    );
  }

  Future<void> cleanupCompletedTasks() async {
    debugPrint('Checking for expired completed tasks.');
    final result = await _db
        .query('tasks')
        .where('isCompleted', '=', true)
        .where('completedAt', 'IS NOT', null)
        .limit(_pageSize);
    final completedTasks = await _fetchAllPages(result);
    final expiredTasks = completedTasks
        .where((task) => task.shouldAutoDelete)
        .toList();
    if (expiredTasks.isEmpty) {
      debugPrint('No expired completed tasks found.');
      return;
    }
    debugPrint('Found ${expiredTasks.length} expired completed task(s).');
    for (final task in expiredTasks) {
      final completedAt = task.completedAt;
      if (!task.isCompleted || completedAt == null || !task.shouldAutoDelete) {
        continue;
      }
      final hook = _beforeConditionalDelete;
      if (hook != null) {
        await hook(task.id);
      }
      await GrowthRepository.instance.preserveTaskProgress(_db, task.id);

      final deleteResult = await _db
          .delete('tasks')
          .where('id', '=', task.id)
          .where('isCompleted', '=', true)
          .where('completedAt', '=', completedAt.toUtc().toIso8601String());
      if (deleteResult.hasErrors) throw Exception(deleteResult.message);
      await _db.flush();
      await NotificationService.instance.refresh();
      debugPrint('Conditional cleanup processed for task: ${task.id}');
    }
    debugPrint('Completed task cleanup finished.');
  }

  Stream<List<Task>> watchTasks() =>
      _db.query('tasks').watch().asyncMap((_) async {
        final tasks = await getAllTasks();
        debugPrint('Task stream returned ${tasks.length} task(s).');
        return tasks;
      });
}
