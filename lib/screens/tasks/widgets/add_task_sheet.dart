import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  static const _categories = ['Work', 'Study', 'health', 'Personal', 'Other'];

  final _formKey = GlobalKey<FormState>();
  String _taskTitle = '';
  String _selectedPriority = 'Medium';
  String _selectedCategory = 'Work';
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _reminderEnabled = true;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;
    final priorityLabels = {
      'Low': translations.priorities.low,
      'Medium': translations.priorities.medium,
      'High': translations.priorities.high,
    };
    final categoryLabels = {
      'Work': translations.categories.work,
      'Study': translations.categories.study,
      'health': translations.categories.health,
      'Personal': translations.categories.personal,
      'Other': translations.categories.other,
    };
    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;
    final controlColor = isDark
        ? colors.surfaceContainerHighest
        : AppColors.searchSurface;
    final categoryBorder = isDark
        ? colors.outlineVariant
        : const Color(0xFFD9DDF0);
    final categoryText = isDark ? colors.onSurface : Colors.black87;
    final mutedText = isDark ? colors.onSurfaceVariant : Colors.black54;

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),

      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            24,
            16,
            24,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),

          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // DRAG HANDLE
                Center(
                  child: Container(
                    width: 60,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isDark ? colors.outline : const Color(0xFFDAD7E6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // HEADER
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xFFE5E0FF),
                      child: Icon(Icons.add_task, color: AppColors.primary),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        translations.addNewTask,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      tooltip: translations.close,
                      icon: const Icon(Icons.close),
                      style: IconButton.styleFrom(
                        backgroundColor: controlColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // TASK TITLE
                Text(translations.taskTitle),
                const SizedBox(height: 8),

                TextFormField(
                  onChanged: (value) {
                    _taskTitle = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return translations.taskTitleRequired;
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: translations.taskTitleHint,
                    filled: true,
                    fillColor: controlColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // PRIORITY
                Text(translations.priority),
                const SizedBox(height: 10),

                Row(
                  children: ['Low', 'Medium', 'High'].map((priority) {
                    final isSelected = _selectedPriority == priority;

                    final priorityColor = priority == 'Low'
                        ? Colors.green
                        : priority == 'Medium'
                        ? Colors.orange
                        : Colors.red;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedPriority = priority;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsetsDirectional.only(end: 7),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? priorityColor.withValues(alpha: 0.20)
                                : controlColor,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: isSelected
                                  ? priorityColor
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Text(
                            priorityLabels[priority] ?? priority,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                // CATEGORY
                Text(translations.category),
                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _categories.map((category) {
                    final isSelected = _selectedCategory == category;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : controlColor,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: categoryBorder),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isSelected) ...[
                              const Icon(
                                Icons.check,
                                size: 15,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 5),
                            ],
                            Text(
                              categoryLabels[category] ?? category,
                              style: TextStyle(
                                fontSize: 13,
                                color: isSelected ? Colors.white : categoryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                // DATE AND TIME
                Row(
                  children: [
                    // DUE DATE
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(translations.dueDate),
                          const SizedBox(height: 8),

                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: controlColor,
                                foregroundColor: colors.onSurface,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                side: BorderSide.none,
                              ),
                              onPressed: () async {
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate: _selectedDate,
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2100),
                                );

                                if (mounted && date != null) {
                                  setState(() {
                                    _selectedDate = date;
                                  });
                                }
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Flexible(
                                    child: Text(
                                      MaterialLocalizations.of(context)
                                          .formatCompactDate(_selectedDate),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const Icon(Icons.calendar_today, size: 18),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),

                    // DUE TIME
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(translations.dueTime),
                          const SizedBox(height: 8),

                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: controlColor,
                                foregroundColor: colors.onSurface,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                side: BorderSide.none,
                              ),
                              onPressed: () async {
                                final time = await showTimePicker(
                                  context: context,
                                  initialTime: _selectedTime,
                                );

                                if (mounted && time != null) {
                                  setState(() {
                                    _selectedTime = time;
                                  });
                                }
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(_selectedTime.format(context)),
                                  const Icon(Icons.access_time, size: 19),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // LOCAL REMINDER
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: controlColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.notifications_active_outlined,
                        color: isDark ? colors.primary : AppColors.primary,
                        size: 23,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translations.localReminder,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              translations.reminderDescription,
                              style: TextStyle(color: mutedText),
                            ),
                          ],
                        ),
                      ),

                      Switch(
                        value: _reminderEnabled,
                        activeThumbColor: Colors.white,
                        activeTrackColor: AppColors.primary,
                        onChanged: (value) {
                          setState(() {
                            _reminderEnabled = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // SAVE TASK
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: _saveTask,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.check),
                        const SizedBox(width: 10),
                        Text(
                          translations.saveTask,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, _taskTitle.trim());
    }
  }
}
