import 'package:flutter/material.dart';

import 'repositories/task_repository.dart';
import '../screens/tasks/models/task_model.dart';

class PersistenceTest {
  static const String testId = 'persistence_test_001';

  static Future<void> run() async {
    final repository = TaskRepository();

    debugPrint('========== PERSISTENCE TEST START ==========');

    final existingTask = await repository.getTaskById(testId);

    if (existingTask == null) {
      final task = Task(
        id: testId,
        title: 'Persistence Test Task',
        priority: 'High',
        category: 'Work',
        dueDate: DateTime.now(),
        dueTime: const TimeOfDay(hour: 10, minute: 30),
        reminder: true,
        isCompleted: false,
      );

      await repository.insertTask(task);

      debugPrint('PHASE 1: Test task saved successfully.');
      debugPrint('Stop and restart the application.');
    } else {
      debugPrint('PHASE 2: Existing task retrieved.');
      debugPrint('Task ID: ${existingTask.id}');
      debugPrint('Task title: ${existingTask.title}');

      if (existingTask.title != 'Persistence Test Task') {
        throw StateError('Unexpected test task data.');
      }

      debugPrint('PERSISTENCE TEST PASSED!');

      await repository.deleteTask(testId);

      debugPrint('Test task cleaned up.');
    }

    debugPrint('========== PERSISTENCE TEST END ==========');
  }
}
