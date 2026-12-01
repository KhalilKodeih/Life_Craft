import '../models/task_model.dart';

class TaskSorter {
  // Prevent unnecessary class instantiation.
  TaskSorter._();

  // ==========================================
  // SORT TASK LIST
  // ==========================================

  static List<Task> sortTasks(Iterable<Task> tasks) {
    final sortedTasks = List<Task>.of(tasks);

    sortedTasks.sort(compareTasks);

    return sortedTasks;
  }

  // ==========================================
  // COMPARE TWO TASKS
  // ==========================================

  static int compareTasks(Task a, Task b) {
    // 1. Pending tasks before completed tasks.
    if (a.isCompleted != b.isCompleted) {
      return a.isCompleted ? 1 : -1;
    }

    // 2. Earlier due dates first.
    final dateComparison = _dateOnly(a.dueDate).compareTo(_dateOnly(b.dueDate));

    if (dateComparison != 0) {
      return dateComparison;
    }

    // 3. Earlier due times first.
    final timeComparison = _timeInMinutes(a).compareTo(_timeInMinutes(b));

    if (timeComparison != 0) {
      return timeComparison;
    }

    // 4. Higher priority first.
    final priorityComparison = a.priorityRank.compareTo(b.priorityRank);

    if (priorityComparison != 0) {
      return priorityComparison;
    }

    // 5. Consistent tie-breaker.
    return a.id.compareTo(b.id);
  }

  // ==========================================
  // DATE NORMALIZATION
  // ==========================================

  static DateTime _dateOnly(DateTime date) {
    final localDate = date.toLocal();

    return DateTime(localDate.year, localDate.month, localDate.day);
  }

  // ==========================================
  // TIME NORMALIZATION
  // ==========================================

  static int _timeInMinutes(Task task) {
    final time = task.dueTime;

    // Tasks without a due time appear after
    // all timed tasks on the same date.
    if (time == null) {
      return 24 * 60;
    }

    return (time.hour * 60) + time.minute;
  }
}
