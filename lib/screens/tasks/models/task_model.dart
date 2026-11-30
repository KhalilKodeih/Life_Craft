import 'package:flutter/material.dart';

class Task {
  final String id;
  final String title;
  final String? description;
  final String priority;
  final String category;
  final DateTime dueDate;
  final TimeOfDay? dueTime;
  final bool reminder;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.description,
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
      'description': description,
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

  // Convert database datetime into a Dart DateTime.
  static DateTime _parseDueDate(dynamic value) {
    if (value is DateTime) {
      return value;
    }

    if (value is String) {
      return DateTime.parse(value);
    }

    throw FormatException('Unsupported dueDate value: $value');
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
      description: map['description'] as String?,
      priority: map['priority'] as String,
      category: map['category'] as String,
      dueDate: _parseDueDate(map['dueDate']),
      dueTime: parsedTime,
      reminder: map['reminder'] as bool,
      isCompleted: map['isCompleted'] as bool,
    );
  }
}
