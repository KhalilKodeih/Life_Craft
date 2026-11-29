import 'package:flutter/material.dart';

class Task {
  final String id;
  final String title;
  final String priority;
  final String category;
  final DateTime dueDate;
  final TimeOfDay? dueTime;
  final bool reminder;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.priority,
    required this.category,
    required this.dueDate,
    this.dueTime,
    this.reminder = true,
    this.isCompleted = false,
  });

  // Convert Task object into database data.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'priority': priority,
      'category': category,
      'dueDate': dueDate.toIso8601String(),
      'dueTime': dueTime == null
          ? null
          : '${dueTime!.hour.toString().padLeft(2, '0')}:'
                '${dueTime!.minute.toString().padLeft(2, '0')}',
      'reminder': reminder,
      'isCompleted': isCompleted,
    };
  }

  // Convert database data into a Task object.
  factory Task.fromMap(Map<String, dynamic> map) {
    final timeString = map['dueTime'] as String?;
    TimeOfDay? parsedTime;

    if (timeString != null && timeString.isNotEmpty) {
      final parts = timeString.split(':');

      parsedTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    }

    return Task(
      id: map['id'] as String,
      title: map['title'] as String,
      priority: map['priority'] as String,
      category: map['category'] as String,
      dueDate: DateTime.parse(map['dueDate'] as String),
      dueTime: parsedTime,
      reminder: map['reminder'] as bool,
      isCompleted: map['isCompleted'] as bool,
    );
  }
}
