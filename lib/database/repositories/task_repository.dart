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
  }

  // READ
  Future<List<Task>> getAllTasks() async {
    final result = await _db.query('tasks');

    if (result.hasErrors) {
      throw Exception('Failed to retrieve tasks.');
    }

    return result.data.map((taskMap) => Task.fromMap(taskMap)).toList();
  }

  // UPDATE
  Future<void> updateTask(Task task) async {
    final data = task.toMap();
    data.remove('id');

    final result = await _db.update('tasks', data).where('id', '=', task.id);

    if (result.hasErrors) {
      throw Exception(result.message);
    }
  }

  // DELETE
  Future<void> deleteTask(String id) async {
    final result = await _db.delete('tasks').where('id', '=', id);

    if (result.hasErrors) {
      throw Exception(result.message);
    }
  }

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

  Future<void> toggleTaskCompletion(String id) async {
    final task = await getTaskById(id);

    if (task == null) {
      throw Exception('Task not found.');
    }

    task.isCompleted = !task.isCompleted;

    await updateTask(task);
  }

  Stream<List<Task>> watchTasks() {
    return _db
        .query('tasks')
        .watch()
        .map(
          (taskMaps) =>
              taskMaps.map((taskMap) => Task.fromMap(taskMap)).toList(),
        );
  }
}
