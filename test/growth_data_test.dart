import 'package:flutter_test/flutter_test.dart';
import 'package:life_craft/screens/growth/models/growth_data.dart';

void main() {
  test('legacy growth items receive IDs that survive serialization', () {
    final growth = GrowthData.fromJson({
      'habits': [
        {
          'title': 'Read',
          'schedules': {'2025-01-01': 'daily'},
          'checkIns': <String>[],
        },
      ],
      'targets': [
        {'title': 'Learn Dart', 'type': 'skill', 'target': 5, 'completed': 0},
      ],
    });

    final habitId = growth.habits.single.id;
    final targetId = growth.targets.single.id;
    final restored = GrowthData.fromJson(growth.toJson());

    expect(habitId, isNotEmpty);
    expect(targetId, isNotEmpty);
    expect(restored.habits.single.id, habitId);
    expect(restored.targets.single.id, targetId);
  });

  test('editing and progress updates preserve growth item IDs', () {
    final habit = Habit(
      id: 'habit-id',
      title: 'Read',
      schedules: const {'2025-01-01': HabitSchedule.daily},
    );
    final target = GrowthTarget(
      id: 'target-id',
      title: 'Learn Dart',
      type: GrowthTargetType.skill,
      target: 5,
      completed: 0,
    );

    expect(
      habit
          .edit(
            'Read more',
            HabitSchedule.weekdays,
            '2025-01-02',
            reminderMinutes: 600,
          )
          .id,
      habit.id,
    );
    expect(habit.checkIn('2025-01-01', true).id, habit.id);
    expect(habit.archive('2025-01-02').id, habit.id);
    expect(target.copyWith(completed: 1).id, target.id);
  });
}
