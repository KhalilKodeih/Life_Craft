import 'dart:async';

import 'package:flutter/foundation.dart';

import '../database/repositories/task_repository.dart';

class TaskCleanupService {
  TaskCleanupService({TaskRepository? repository})
    : _repository = repository ?? TaskRepository();

  final TaskRepository _repository;

  Timer? _midnightTimer;

  bool _isCleaning = false;
  bool _isScheduling = false;
  bool _isDisposed = false;

  // ==========================================
  // SERVICE STATUS
  // ==========================================

  bool get isCleaning => _isCleaning;

  bool get isScheduling => _isScheduling;

  // ==========================================
  // CALCULATE NEXT LOCAL MIDNIGHT
  // ==========================================

  DateTime get nextMidnight {
    final now = DateTime.now();

    return DateTime(now.year, now.month, now.day + 1);
  }

  // ==========================================
  // RUN COMPLETED TASK CLEANUP
  // ==========================================

  Future<void> runCleanup() async {
    if (_isDisposed) return;

    // Prevent overlapping cleanup operations.
    if (_isCleaning) {
      debugPrint('Task cleanup is already running.');
      return;
    }

    _isCleaning = true;

    try {
      debugPrint('========== TASK CLEANUP STARTED ==========');

      await _repository.cleanupCompletedTasks();

      debugPrint('Task cleanup completed successfully.');
    } catch (error, stackTrace) {
      debugPrint('Task cleanup failed: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isCleaning = false;

      debugPrint('========== TASK CLEANUP FINISHED ==========');
    }
  }

  // ==========================================
  // START AUTOMATIC MIDNIGHT SCHEDULING
  // ==========================================

  void startMidnightScheduling({required Future<void> Function() onMidnight}) {
    if (_isDisposed) return;

    // Cancel any previously scheduled timer.
    _midnightTimer?.cancel();

    _isScheduling = true;

    final midnight = nextMidnight;

    final remaining = midnight.difference(DateTime.now());

    final delay = remaining.isNegative ? Duration.zero : remaining;

    debugPrint('========== MIDNIGHT CLEANUP SCHEDULED ==========');

    debugPrint('Next local midnight: $midnight');

    debugPrint(
      'Time remaining: '
      '${delay.inHours}h '
      '${delay.inMinutes.remainder(60)}m '
      '${delay.inSeconds.remainder(60)}s',
    );

    debugPrint('========== END CLEANUP SCHEDULE ==========');

    _midnightTimer = Timer(delay, () async {
      if (_isDisposed || !_isScheduling) return;

      // Re-arm the timer for the following midnight.
      startMidnightScheduling(onMidnight: onMidnight);

      debugPrint('Midnight cleanup timer triggered.');

      try {
        await onMidnight();
      } catch (error, stackTrace) {
        debugPrint('Midnight cleanup trigger failed: $error');
        debugPrintStack(stackTrace: stackTrace);
      }
    });
  }

  // ==========================================
  // STOP AUTOMATIC MIDNIGHT SCHEDULING
  // ==========================================

  void stopMidnightScheduling() {
    _isScheduling = false;

    _midnightTimer?.cancel();
    _midnightTimer = null;

    debugPrint('Midnight cleanup scheduling stopped.');
  }

  // ==========================================
  // DISPOSE SERVICE
  // ==========================================

  void dispose() {
    _isDisposed = true;

    stopMidnightScheduling();

    debugPrint('TaskCleanupService disposed.');
  }
}
