import 'dart:math' as math;

/// Represents today's local calendar date in UTC so day arithmetic
/// stays consistent across daylight saving time changes.
DateTime growthToday() {
  final local = DateTime.now();
  return DateTime.utc(local.year, local.month, local.day);
}

String growthDayKey(DateTime day) => day.toIso8601String().substring(0, 10);

enum HabitSchedule { daily, weekdays }

class Habit {
  const Habit({
    required this.title,
    required this.schedules,
    this.checkIns = const {},
    this.archivedFrom,
  });

  final String title;

  /// Each schedule change applies from its effective date onward.
  final Map<String, HabitSchedule> schedules;
  final Set<String> checkIns;
  final String? archivedFrom;

  HabitSchedule? scheduleOn(String day) {
    String? latest;
    for (final date in schedules.keys) {
      if (date.compareTo(day) <= 0 &&
          (latest == null || date.compareTo(latest) > 0)) {
        latest = date;
      }
    }
    return schedules[latest];
  }

  bool isScheduled(DateTime day) {
    final key = growthDayKey(day);
    final archiveDate = archivedFrom;
    if (archiveDate != null && key.compareTo(archiveDate) >= 0) return false;

    return switch (scheduleOn(key)) {
      HabitSchedule.daily => true,
      HabitSchedule.weekdays => day.weekday <= DateTime.friday,
      null => false,
    };
  }

  Habit edit(String title, HabitSchedule schedule, String today) {
    return Habit(
      title: title,
      schedules: {
        ...schedules,
        if (scheduleOn(today) != schedule) today: schedule,
      },
      checkIns: checkIns,
    );
  }

  Habit checkIn(String day, bool complete) {
    final dates = {...checkIns};
    if (complete) {
      dates.add(day);
    } else {
      dates.remove(day);
    }
    return Habit(title: title, schedules: schedules, checkIns: dates);
  }

  Habit archive(String today) => Habit(
    title: title,
    schedules: schedules,
    checkIns: checkIns,
    archivedFrom: today,
  );

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    title: json['title'] as String,
    schedules: (json['schedules'] as Map<String, dynamic>).map(
      (date, name) =>
          MapEntry(date, HabitSchedule.values.byName(name as String)),
    ),
    checkIns: (json['checkIns'] as List<dynamic>).cast<String>().toSet(),
    archivedFrom: json['archivedFrom'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'schedules': schedules.map(
      (date, schedule) => MapEntry(date, schedule.name),
    ),
    'checkIns': checkIns.toList(),
    'archivedFrom': archivedFrom,
  };
}

enum GrowthTargetType { goal, skill }

class GrowthTarget {
  const GrowthTarget({
    required this.title,
    required this.type,
    required this.target,
    required this.completed,
    this.taskIds = const {},
  });

  final String title;
  final GrowthTargetType type;
  final int target;
  final int completed;
  final Set<String> taskIds;

  double get progress => completed / target;

  int effectiveCompleted(Set<String> completedTaskIds) =>
      (completed + taskIds.intersection(completedTaskIds).length).clamp(
        0,
        target,
      );

  GrowthTarget copyWith({int? completed, Set<String>? taskIds}) => GrowthTarget(
    title: title,
    type: type,
    target: target,
    completed: completed ?? this.completed,
    taskIds: taskIds ?? this.taskIds,
  );

  factory GrowthTarget.fromJson(Map<String, dynamic> json) => GrowthTarget(
    title: json['title'] as String,
    type: GrowthTargetType.values.byName(json['type'] as String),
    target: json['target'] as int,
    completed: json['completed'] as int,
    taskIds: (json['taskIds'] as List<dynamic>?)?.cast<String>().toSet() ?? {},
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'type': type.name,
    'target': target,
    'completed': completed,
    'taskIds': taskIds.toList(),
  };
}

class GrowthData {
  const GrowthData({this.habits = const [], this.targets = const []});

  final List<Habit> habits;
  final List<GrowthTarget> targets;

  GrowthData copyWith({List<Habit>? habits, List<GrowthTarget>? targets}) =>
      GrowthData(
        habits: habits ?? this.habits,
        targets: targets ?? this.targets,
      );

  factory GrowthData.fromJson(Map<String, dynamic> json) => GrowthData(
    habits: (json['habits'] as List<dynamic>)
        .map((habit) => Habit.fromJson(habit as Map<String, dynamic>))
        .toList(),
    targets: (json['targets'] as List<dynamic>)
        .map((target) => GrowthTarget.fromJson(target as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'habits': habits.map((habit) => habit.toJson()).toList(),
    'targets': targets.map((target) => target.toJson()).toList(),
  };
}

class HabitDay {
  HabitDay(this.date, Iterable<Habit> habits) {
    for (final habit in habits.where((habit) => habit.isScheduled(date))) {
      scheduled++;
      if (habit.checkIns.contains(growthDayKey(date))) completed++;
    }
  }

  final DateTime date;
  int scheduled = 0;
  int completed = 0;

  double get progress => scheduled == 0 ? 0 : completed / scheduled;
  bool get complete => scheduled > 0 && completed == scheduled;
}

class HabitStatistics {
  HabitStatistics(this.today, this.habits);

  final DateTime today;
  final List<Habit> habits;

  late final List<HabitDay> week = List.generate(
    DateTime.daysPerWeek,
    (index) =>
        HabitDay(today.add(Duration(days: index + 1 - today.weekday)), habits),
  );

  Iterable<HabitDay> get elapsedDays =>
      week.where((day) => !day.date.isAfter(today) && day.scheduled > 0);

  int get weeklyScheduled =>
      elapsedDays.fold(0, (sum, day) => sum + day.scheduled);

  int get weeklyCompleted =>
      elapsedDays.fold(0, (sum, day) => sum + day.completed);

  double get weeklyCompletion =>
      weeklyScheduled == 0 ? 0 : weeklyCompleted / weeklyScheduled;

  double get consistency {
    final days = elapsedDays;
    if (days.isEmpty) return 0;
    return days.fold(0.0, (sum, day) => sum + day.progress) / days.length;
  }

  int streak({Habit? habit}) {
    final tracked = habit == null ? habits : [habit];
    final dates = tracked.expand((habit) => habit.schedules.keys);
    if (dates.isEmpty) return 0;

    final firstDay = dates.map((date) => DateTime.parse('${date}T00:00:00Z'));
    final daysTracked = firstDay
        .map((date) => today.difference(date).inDays + 1)
        .reduce(math.max);

    var streak = 0;
    for (var offset = 0; offset < daysTracked; offset++) {
      final day = HabitDay(today.subtract(Duration(days: offset)), tracked);
      if (day.scheduled == 0) continue;
      if (day.complete) {
        streak++;
      } else if (offset > 0) {
        break;
      }
    }
    return streak;
  }
}
