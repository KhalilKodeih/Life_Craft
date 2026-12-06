import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';
import '../models/growth_data.dart';

class GrowthEditor extends StatefulWidget {
  const GrowthEditor.habit({super.key, this.habit})
    : target = null,
      targetType = null;

  const GrowthEditor.target({super.key, required this.targetType, this.target})
    : habit = null;

  final Habit? habit;
  final GrowthTarget? target;
  final GrowthTargetType? targetType;

  @override
  State<GrowthEditor> createState() => _GrowthEditorState();
}

class _GrowthEditorState extends State<GrowthEditor> {
  final _form = GlobalKey<FormState>();

  late final _name = TextEditingController(
    text: widget.habit?.title ?? widget.target?.title,
  );
  late final _target = TextEditingController(
    text: widget.target?.target.toString(),
  );
  late final _completed = TextEditingController(
    text: (widget.target?.completed ?? 0).toString(),
  );
  late HabitSchedule _schedule =
      widget.habit?.scheduleOn(growthDayKey(growthToday())) ??
      HabitSchedule.daily;

  @override
  void dispose() {
    _name.dispose();
    _target.dispose();
    _completed.dispose();
    super.dispose();
  }

  int? _readCount(String? value) {
    // Support Western, Arabic-Indic and Eastern Arabic-Indic digits.
    final text = (value ?? '').trim().replaceAllMapped(RegExp('[٠-٩۰-۹]'), (
      match,
    ) {
      final code = match[0]!.codeUnitAt(0);
      final zero = code >= 0x6f0 ? 0x6f0 : 0x660;
      return (code - zero).toString();
    });
    if (!RegExp(r'^\d+$').hasMatch(text)) return null;
    return int.tryParse(text);
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;

    final name = _name.text.trim();
    final type = widget.targetType;
    if (type != null) {
      Navigator.pop(
        context,
        GrowthTarget(
          title: name,
          type: type,
          target: _readCount(_target.text)!,
          completed: _readCount(_completed.text)!,
          taskIds: widget.target?.taskIds ?? const {},
        ),
      );
      return;
    }

    final today = growthDayKey(growthToday());
    Navigator.pop(
      context,
      widget.habit?.edit(name, _schedule, today) ??
          Habit(title: name, schedules: {today: _schedule}),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).growth;
    final title = switch (widget.targetType) {
      GrowthTargetType.goal => widget.target == null ? t.newGoal : t.editGoal,
      GrowthTargetType.skill =>
        widget.target == null ? t.newSkill : t.editSkill,
      null => widget.habit == null ? t.addHabit : t.editHabit,
    };
    final isSkill = widget.targetType == GrowthTargetType.skill;

    return AlertDialog(
      title: Text(title),
      scrollable: true,
      content: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _name,
              decoration: InputDecoration(labelText: t.name),
              textCapitalization: TextCapitalization.sentences,
              maxLength: 120,
              validator: (value) =>
                  value == null || value.trim().isEmpty ? t.nameRequired : null,
            ),
            const SizedBox(height: AppSpacing.sm),
            if (widget.targetType == null)
              DropdownButtonFormField<HabitSchedule>(
                initialValue: _schedule,
                isExpanded: true,
                decoration: InputDecoration(labelText: t.schedule),
                items: [
                  DropdownMenuItem(
                    value: HabitSchedule.daily,
                    child: Text(t.daily),
                  ),
                  DropdownMenuItem(
                    value: HabitSchedule.weekdays,
                    child: Text(t.weekdays),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _schedule = value);
                },
              )
            else ...[
              TextFormField(
                controller: _target,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: isSkill ? t.targetSessions : t.target,
                ),
                validator: (value) =>
                    (_readCount(value) ?? 0) < 1 ? t.targetRequired : null,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _completed,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: isSkill ? t.completedSessions : t.completed,
                ),
                validator: (value) {
                  final count = _readCount(value);
                  final target = _readCount(_target.text);

                  return count == null || (target != null && count > target)
                      ? t.completedInvalid
                      : null;
                },
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(t.save)),
      ],
    );
  }
}
