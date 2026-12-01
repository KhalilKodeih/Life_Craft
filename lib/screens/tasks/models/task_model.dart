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
  DateTime? completedAt;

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
    this.completedAt,
  });

  // ==========================================
  // DUE DATE AND OVERDUE LOGIC
  // ==========================================

  // Combine the due date and optional due time.
  DateTime get dueDateTime {
    final localDate = dueDate.toLocal();

    if (dueTime != null) {
      return DateTime(
        localDate.year,
        localDate.month,
        localDate.day,
        dueTime!.hour,
        dueTime!.minute,
      );
    }

    // Tasks without a due time expire at the
    // beginning of the following day.
    return DateTime(localDate.year, localDate.month, localDate.day + 1);
  }

  // Check whether a pending task is overdue.
  bool get isOverdue {
    if (isCompleted) return false;

    final now = DateTime.now();

    return !now.isBefore(dueDateTime);
  }

  // Calculate how long the task has been overdue.
  Duration get overdueDuration {
    if (isCompleted) return Duration.zero;

    final now = DateTime.now();

    if (now.isBefore(dueDateTime)) {
      return Duration.zero;
    }

    return now.difference(dueDateTime);
  }

  // Calculate the number of calendar days overdue.
  int get daysOverdue {
    if (!isOverdue) return 0;

    final now = DateTime.now();
    final localDate = dueDate.toLocal();

    // Use UTC calendar dates to avoid daylight
    // saving time differences.
    final todayUtc = DateTime.utc(now.year, now.month, now.day);

    final dueDateUtc = DateTime.utc(
      localDate.year,
      localDate.month,
      localDate.day,
    );

    return todayUtc.difference(dueDateUtc).inDays;
  }

  // ==========================================
  // COMPLETION LOGIC
  // ==========================================

  // Mark the task as completed.
  void markCompleted() {
    if (isCompleted && completedAt != null) return;

    isCompleted = true;
    completedAt = DateTime.now();
  }

  // Mark the task as pending again.
  void markPending() {
    isCompleted = false;
    completedAt = null;
  }

  // Toggle the completion status.
  void toggleCompletion() {
    if (isCompleted) {
      markPending();
    } else {
      markCompleted();
    }
  }

  // ==========================================
  // AUTOMATIC CLEANUP LOGIC
  // ==========================================

  // Completed tasks expire at the beginning
  // of the day following their completion.
  DateTime? get cleanupDateTime {
    if (!isCompleted || completedAt == null) {
      return null;
    }

    final localCompletion = completedAt!.toLocal();

    return DateTime(
      localCompletion.year,
      localCompletion.month,
      localCompletion.day + 1,
    );
  }

  // Check whether a completed task is eligible
  // for automatic deletion.
  bool get shouldAutoDelete {
    final cleanupTime = cleanupDateTime;

    if (cleanupTime == null) return false;

    return !DateTime.now().isBefore(cleanupTime);
  }

  // ==========================================
  // PRIORITY SORTING
  // ==========================================

  // Lower rank means higher priority.
  int get priorityRank {
    switch (priority.trim().toLowerCase()) {
      case 'high':
        return 0;

      case 'medium':
        return 1;

      case 'low':
        return 2;

      default:
        return 3;
    }
  }

  // ==========================================
  // DATABASE SERIALIZATION
  // ==========================================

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
      'completedAt': completedAt?.toUtc().toIso8601String(),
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

  // Parse the optional completion timestamp.
  static DateTime? _parseCompletedAt(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is DateTime) {
      return value;
    }

    if (value is String) {
      return DateTime.parse(value);
    }

    throw FormatException('Unsupported completedAt value: $value');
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
      completedAt: _parseCompletedAt(map['completedAt']),
    );
  }
}
