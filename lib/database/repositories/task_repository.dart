import 'package:flutter/foundation.dart';

import '../app_database.dart';
import '../../screens/tasks/models/task_model.dart';

class TaskRepository {
  final _db = AppDatabase.instance;

  // CREATE
  Future<void> insertTask(Task task) async {
    final result = await _db.insert('tasks', task.toMap());

    if (result.hasErrors) {
      throw Exception(result.message);
    }

    // Persist pending writes to storage.
    await _db.flush();

    debugPrint('Task inserted and database flushed: ${task.id}');
  }

  // READ
  Future<List<Task>> getAllTasks() async {
    final result = await _db.query('tasks');

    if (result.hasErrors) {
      throw Exception('Failed to retrieve tasks.');
    }

    final tasks = result.data.map((taskMap) => Task.fromMap(taskMap)).toList();

    debugPrint('Database query returned ${tasks.length} task(s).');

    return tasks;
  }

  // UPDATE
  Future<void> updateTask(Task task) async {
    final data = task.toMap();
    data.remove('id');

    final result = await _db.update('tasks', data).where('id', '=', task.id);

    if (result.hasErrors) {
      throw Exception(result.message);
    }

    // Persist updated data.
    await _db.flush();

    debugPrint('Task updated and database flushed: ${task.id}');
  }

  // DELETE
  Future<void> deleteTask(String id) async {
    final result = await _db.delete('tasks').where('id', '=', id);

    if (result.hasErrors) {
      throw Exception(result.message);
    }

    // Persist the deletion.
    await _db.flush();

    debugPrint('Task deleted and database flushed: $id');
  }

  // READ BY ID
  Future<Task?> getTaskById(String id) async {
    final result = await _db.query('tasks').where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Failed to retrieve task.');
    }

    if (result.data.isEmpty) {
      return null;
    }

    return Task.fromMap(result.data.first);
  }

  // TOGGLE COMPLETION
  Future<void> toggleTaskCompletion(String id) async {
    final task = await getTaskById(id);

    if (task == null) {
      throw Exception('Task not found.');
    }

    task.isCompleted = !task.isCompleted;

    await updateTask(task);
  }

  // WATCH DATABASE CHANGES
  Stream<List<Task>> watchTasks() {
    return _db.query('tasks').watch().map((taskMaps) {
      final tasks = taskMaps.map((taskMap) => Task.fromMap(taskMap)).toList();

      debugPrint('Task stream returned ${tasks.length} task(s).');

      return tasks;
    });
  }
}
