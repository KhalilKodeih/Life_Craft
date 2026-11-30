import 'package:flutter/material.dart';

import 'repositories/task_repository.dart';
import '../screens/tasks/models/task_model.dart';

class ReactiveTest {
  static Future<void> run() async {
    final repository = TaskRepository();

    debugPrint('========== REACTIVE TEST START ==========');

    final task = Task(
      id: 'reactive_${DateTime.now().microsecondsSinceEpoch}',
      title: 'Reactive Test Task',
      priority: 'High',
      category: 'Work',
      dueDate: DateTime.now(),
      dueTime: const TimeOfDay(hour: 10, minute: 30),
      reminder: true,
      isCompleted: false,
    );

    final stream = repository.watchTasks().asBroadcastStream();

    final subscription = stream.listen((tasks) {
      debugPrint('STREAM UPDATE: ${tasks.length} task(s)');

      for (final item in tasks) {
        debugPrint('${item.title} | Completed: ${item.isCompleted}');
      }
    });

    const timeout = Duration(seconds: 10);

    try {
      // 1. INSERT
      final inserted = stream
          .firstWhere((tasks) => tasks.any((item) => item.id == task.id))
          .timeout(timeout);

      await Future.wait([inserted, repository.insertTask(task)]);

      debugPrint('INSERT STREAM TEST PASSED');

      // 2. COMPLETE
      final completed = stream
          .firstWhere(
            (tasks) =>
                tasks.any((item) => item.id == task.id && item.isCompleted),
          )
          .timeout(timeout);

      await Future.wait([completed, repository.toggleTaskCompletion(task.id)]);

      debugPrint('COMPLETION STREAM TEST PASSED');

      // 3. DELETE
      final deleted = stream
          .firstWhere((tasks) => !tasks.any((item) => item.id == task.id))
          .timeout(timeout);

      await Future.wait([deleted, repository.deleteTask(task.id)]);

      debugPrint('DELETE STREAM TEST PASSED');

      debugPrint('ALL REACTIVE TESTS PASSED!');
    } finally {
      await subscription.cancel();
      debugPrint('========== REACTIVE TEST END ==========');
    }
  }
}
