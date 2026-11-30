import 'package:flutter/material.dart';

import '../../../database/repositories/task_repository.dart';
import '../../../theme/app_colors.dart';
import '../../../i18n/strings.g.dart';
import '../models/task_model.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key, this.task});

  // Null = Create mode.
  // Existing task = Edit mode.
  final Task? task;

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  static const _categories = ['Work', 'Study', 'health', 'Personal', 'Other'];

  static const _priorities = ['Low', 'Medium', 'High'];

  final _formKey = GlobalKey<FormState>();
  final _repository = TaskRepository();

  String _taskTitle = '';
  String _taskDescription = '';

  String _selectedPriority = 'Medium';
  String _selectedCategory = 'Work';

  DateTime _selectedDate = DateUtils.dateOnly(DateTime.now());
  TimeOfDay? _selectedTime;

  bool _reminderEnabled = true;
  bool _isSaving = false;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();

    final task = widget.task;

    if (task != null) {
      _taskTitle = task.title;
      _taskDescription = task.description ?? '';

      _selectedPriority = _priorities.firstWhere(
        (priority) =>
            priority.toLowerCase() == task.priority.trim().toLowerCase(),
        orElse: () => 'Medium',
      );

      _selectedCategory = _categories.firstWhere(
        (category) =>
            category.toLowerCase() == task.category.trim().toLowerCase(),
        orElse: () => 'Work',
      );

      _selectedDate = DateUtils.dateOnly(task.dueDate.toLocal());

      _selectedTime = task.dueTime;
      _reminderEnabled = task.reminder;
    }
  }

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
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: isDark
                          ? colors.primaryContainer
                          : const Color(0xFFE5E0FF),
                      child: Icon(
                        _isEditing ? Icons.edit_outlined : Icons.add_task,
                        color: isDark
                            ? colors.onPrimaryContainer
                            : AppColors.primary,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        _isEditing
                            ? translations.editTask
                            : translations.addNewTask,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: _isSaving
                          ? null
                          : () => Navigator.pop(context),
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
                  initialValue: _taskTitle,
                  enabled: !_isSaving,
                  textCapitalization: TextCapitalization.sentences,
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

                // TASK DESCRIPTION
                Row(
                  children: [
                    Text(translations.taskDescription),

                    const SizedBox(width: 6),

                    Text(
                      '(${translations.optional})',
                      style: TextStyle(color: mutedText, fontSize: 12),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                TextFormField(
                  initialValue: _taskDescription,
                  enabled: !_isSaving,
                  minLines: 3,
                  maxLines: 5,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (value) {
                    _taskDescription = value;
                  },
                  decoration: InputDecoration(
                    hintText: translations.taskDescriptionHint,
                    filled: true,
                    fillColor: controlColor,
                    alignLabelWithHint: true,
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
                  children: _priorities.map((priority) {
                    final isSelected = _selectedPriority == priority;

                    final priorityColor = priority == 'Low'
                        ? Colors.green
                        : priority == 'Medium'
                        ? Colors.orange
                        : Colors.red;

                    return Expanded(
                      child: GestureDetector(
                        onTap: _isSaving
                            ? null
                            : () {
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
                      onTap: _isSaving
                          ? null
                          : () {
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
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                  horizontal: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                side: BorderSide.none,
                              ),
                              onPressed: _isSaving ? null : _selectDate,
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

                    // OPTIONAL DUE TIME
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
                                  horizontal: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                side: BorderSide.none,
                              ),
                              onPressed: _isSaving ? null : _selectTime,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Flexible(
                                    child: Text(
                                      _selectedTime?.format(context) ??
                                          translations.noDueTime,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const Icon(Icons.access_time, size: 19),
                                ],
                              ),
                            ),
                          ),

                          if (_selectedTime != null)
                            TextButton.icon(
                              onPressed: _isSaving
                                  ? null
                                  : () {
                                      setState(() {
                                        _selectedTime = null;
                                      });
                                    },
                              icon: const Icon(Icons.close, size: 16),
                              label: Text(
                                translations.clearDueTime,
                                style: const TextStyle(fontSize: 12),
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
                        onChanged: _isSaving
                            ? null
                            : (value) {
                                setState(() {
                                  _reminderEnabled = value;
                                });
                              },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // SAVE TASK / SAVE CHANGES
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _saveTask,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.check),

                              const SizedBox(width: 10),

                              Text(
                                _isEditing
                                    ? translations.saveChanges
                                    : translations.saveTask,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),

                // DELETE TASK — EDIT MODE ONLY
                if (_isEditing) ...[
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: OutlinedButton.icon(
                      onPressed: _isSaving ? null : _confirmDelete,
                      icon: const Icon(Icons.delete_outline),
                      label: Text(
                        translations.deleteTask,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.error,
                        side: BorderSide(color: colors.error),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // SELECT DUE DATE
  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (!mounted || date == null) return;

    setState(() {
      _selectedDate = date;
    });
  }

  // SELECT OPTIONAL DUE TIME
  Future<void> _selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (!mounted || time == null) return;

    setState(() {
      _selectedTime = time;
    });
  }

  // CREATE OR UPDATE TASK
  Future<void> _saveTask() async {
    // Prevent duplicate submissions.
    if (_isSaving) return;

    // Validate the form.
    if (!_formKey.currentState!.validate()) return;

    // Hide the keyboard.
    FocusScope.of(context).unfocus();

    final description = _taskDescription.trim();

    // Preserve the existing ID and completion status
    // when editing a task.
    final task = Task(
      id: widget.task?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: _taskTitle.trim(),
      description: description.isEmpty ? null : description,
      priority: _selectedPriority,
      category: _selectedCategory,
      dueDate: _selectedDate,
      dueTime: _selectedTime,
      reminder: _reminderEnabled,
      isCompleted: widget.task?.isCompleted ?? false,
    );

    setState(() {
      _isSaving = true;
    });

    try {
      if (_isEditing) {
        // UPDATE EXISTING TASK
        await _repository.updateTask(task);

        debugPrint('Task updated successfully.');
      } else {
        // CREATE NEW TASK
        await _repository.insertTask(task);

        debugPrint('Task saved successfully.');
      }

      debugPrint('Task ID: ${task.id}');
      debugPrint('Task title: ${task.title}');

      if (!mounted) return;

      if (ModalRoute.of(context)?.isCurrent == true) {
        final translations = Translations.of(context).tasks;

        if (_isEditing) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(translations.taskUpdated(title: task.title)),
            ),
          );

          Navigator.pop(context);
        } else {
          // Preserve compatibility with the existing
          // Add Task sheet callers.
          Navigator.pop(context, task.title);
        }
      }
    } catch (error) {
      debugPrint('Task save/update failed: $error');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? translations.taskUpdateError
                : translations.taskSaveError,
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // DELETE CONFIRMATION DIALOG
  Future<void> _confirmDelete() async {
    if (_isSaving || widget.task == null) return;

    FocusScope.of(context).unfocus();

    final translations = Translations.of(context).tasks;
    final colors = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: Icon(Icons.delete_outline, color: colors.error, size: 36),
          title: Text(translations.deleteConfirmationTitle),
          content: Text(translations.deleteConfirmationMessage),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(translations.cancel),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
                foregroundColor: colors.onError,
              ),
              child: Text(translations.delete),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    await _deleteTask();
  }

  // DELETE TASK FROM DATABASE
  Future<void> _deleteTask() async {
    final task = widget.task;

    if (_isSaving || task == null) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await _repository.deleteTask(task.id);

      debugPrint('Task deleted successfully: ${task.id}');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      if (ModalRoute.of(context)?.isCurrent == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(translations.taskDeleted(title: task.title))),
        );

        Navigator.pop(context);
      }
    } catch (error) {
      debugPrint('Task deletion failed: $error');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.taskDeleteError)));
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }
}
