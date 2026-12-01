import 'package:flutter/material.dart';

import '../../../database/repositories/task_repository.dart';
import '../../../database/repositories/task_category_repository.dart';
import '../../../theme/app_theme.dart';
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
  static const _builtInCategories = [
    'Work',
    'Study',
    'health',
    'Personal',
    'Other',
  ];
  final _categoryRepository = TaskCategoryRepository();
  List<String> _customCategories = [];
  bool _isCreatingCategory = false;
  List<String> get _categories =>
      {..._builtInCategories, ..._customCategories, _selectedCategory}.toList();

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

  // ==========================================
  // INITIALIZE FORM
  // ==========================================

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

      _selectedCategory = _builtInCategories.firstWhere(
        (category) =>
            category.toLowerCase() == task.category.trim().toLowerCase(),
        orElse: () => task.category,
      );

      _selectedDate = DateUtils.dateOnly(task.dueDate.toLocal());

      _selectedTime = task.dueTime;
      _reminderEnabled = task.reminder;
    }
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await _categoryRepository.getAllCategories();
      if (!mounted) return;
      setState(() {
        _customCategories = categories
            .map((category) => category.name)
            .toList();
        for (final name in _customCategories) {
          if (name.trim().toLowerCase() ==
              _selectedCategory.trim().toLowerCase()) {
            _selectedCategory = name;
            break;
          }
        }
      });
    } catch (error) {
      debugPrint('Category load failed: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(Translations.of(context).tasks.taskLoadError)),
      );
    }
  }

  Future<void> _selectCategory(String category) async {
    if (_isSaving || _isCreatingCategory) return;
    if (category != 'Other') {
      setState(() => _selectedCategory = category);
      return;
    }
    final t = Translations.of(context).tasks;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    String name = '';
    final formKey = GlobalKey<FormState>();
    setState(() => _isCreatingCategory = true);
    try {
      final entered = await showDialog<String>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(arabic ? 'إضافة تصنيف' : 'Add category'),
          content: Form(
            key: formKey,
            child: TextFormField(
              autofocus: true,
              decoration: InputDecoration(labelText: t.category),
              onChanged: (value) => name = value,
              validator: (value) => value == null || value.trim().isEmpty
                  ? (arabic ? 'أدخل اسم التصنيف' : 'Enter a category name')
                  : null,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(t.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, ''),
              child: Text(t.categories.other),
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, name.trim());
                }
              },
              child: Text(arabic ? 'إضافة' : 'Add'),
            ),
          ],
        ),
      );
      if (!mounted || entered == null) return;
      if (entered.isEmpty) {
        setState(() => _selectedCategory = 'Other');
        return;
      }
      final created = await _categoryRepository.createCategory(entered);
      if (!mounted) return;
      setState(() {
        _customCategories = {..._customCategories, created.name}.toList();
        _selectedCategory = created.name;
      });
    } catch (error) {
      if (!mounted) return;
      final message = error is ArgumentError || error is StateError
          ? (arabic
                ? 'اسم التصنيف محجوز أو موجود بالفعل'
                : 'Category name is reserved or already exists')
          : (arabic ? 'تعذر إضافة التصنيف' : 'Could not add category');
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _isCreatingCategory = false);
    }
  }

  // ==========================================
  // REUSABLE INPUT DECORATION
  // ==========================================

  InputDecoration _inputDecoration({
    required String hintText,
    required ColorScheme colors,
    required AppSemanticColors semantic,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: semantic.searchSurface,
      alignLabelWithHint: alignLabelWithHint,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),

      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide.none,
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide(color: colors.error),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide(color: colors.error, width: 1.5),
      ),
    );
  }

  // ==========================================
  // REUSABLE DATE AND TIME BUTTON STYLE
  // ==========================================

  ButtonStyle _dateTimeButtonStyle({
    required ColorScheme colors,
    required AppSemanticColors semantic,
  }) {
    return OutlinedButton.styleFrom(
      backgroundColor: semantic.searchSurface,
      foregroundColor: colors.onSurface,

      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
        horizontal: AppSpacing.sm,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
      ),

      side: BorderSide.none,
    );
  }

  // ==========================================
  // BUILD SHEET
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;

    // CENTRALIZED THEME
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    final controlColor = semantic.searchSurface;
    final categoryBorder = colors.outline;
    final categoryText = colors.onSurface;
    final mutedText = colors.onSurfaceVariant;

    // LOCALIZED PRIORITY LABELS
    final priorityLabels = {
      'Low': translations.priorities.low,
      'Medium': translations.priorities.medium,
      'High': translations.priorities.high,
    };

    // LOCALIZED CATEGORY LABELS
    final categoryLabels = {
      'Work': translations.categories.work,
      'Study': translations.categories.study,
      'health': translations.categories.health,
      'Personal': translations.categories.personal,
      'Other': translations.categories.other,
    };

    // CENTRALIZED PRIORITY COLORS
    final priorityColors = {
      'Low': semantic.priorityLow,
      'Medium': semantic.priorityMedium,
      'High': semantic.priorityHigh,
    };

    final priorityTextColors = {
      'Low': semantic.onPriorityLow,
      'Medium': semantic.onPriorityMedium,
      'High': semantic.onPriorityHigh,
    };

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,

      decoration: BoxDecoration(
        color: colors.surface,

        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.sheet),
        ),
      ),

      child: SafeArea(
        top: false,

        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xxl,
            AppSpacing.lg,
            AppSpacing.xxl,
            MediaQuery.of(context).viewInsets.bottom + AppSpacing.xxl,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ==========================================
                // DRAG HANDLE
                // ==========================================

                Center(
                  child: Container(
                    width: 60,
                    height: 6,

                    decoration: AppDecorations.pill(color: colors.outline),
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // HEADER
                // ==========================================
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: colors.primaryContainer,

                      child: Icon(
                        _isEditing ? Icons.edit_outlined : Icons.add_task,

                        color: colors.onPrimaryContainer,
                      ),
                    ),

                    const SizedBox(width: AppSpacing.md),

                    Expanded(
                      child: Text(
                        _isEditing
                            ? translations.editTask
                            : translations.addNewTask,

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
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
                        foregroundColor: colors.onSurface,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // TASK TITLE
                // ==========================================
                Text(translations.taskTitle),

                const SizedBox(height: AppSpacing.sm),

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

                  decoration: _inputDecoration(
                    hintText: translations.taskTitleHint,
                    colors: colors,
                    semantic: semantic,
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // TASK DESCRIPTION
                // ==========================================
                Row(
                  children: [
                    Text(translations.taskDescription),

                    const SizedBox(width: AppSpacing.xs),

                    Text(
                      '(${translations.optional})',

                      style: TextStyle(color: mutedText, fontSize: 12),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.sm),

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

                  decoration: _inputDecoration(
                    hintText: translations.taskDescriptionHint,
                    colors: colors,
                    semantic: semantic,
                    alignLabelWithHint: true,
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // PRIORITY
                // ==========================================
                Text(translations.priority),

                const SizedBox(height: AppSpacing.md),

                Row(
                  children: _priorities.map((priority) {
                    final isSelected = _selectedPriority == priority;

                    final priorityColor = priorityColors[priority]!;

                    final priorityTextColor = priorityTextColors[priority]!;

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
                          margin: const EdgeInsetsDirectional.only(
                            end: AppSpacing.sm,
                          ),

                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),

                          decoration: BoxDecoration(
                            color: isSelected ? priorityColor : controlColor,

                            borderRadius: BorderRadius.circular(AppRadii.input),

                            border: Border.all(
                              color: isSelected
                                  ? priorityTextColor
                                  : colors.outline,

                              width: isSelected ? 2 : 1,
                            ),
                          ),

                          child: Text(
                            priorityLabels[priority] ?? priority,

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              color: isSelected
                                  ? priorityTextColor
                                  : colors.onSurface,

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

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // CATEGORY
                // ==========================================
                Text(translations.category),

                const SizedBox(height: AppSpacing.md),

                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,

                  children: _categories.map((category) {
                    final isSelected = _selectedCategory == category;

                    return GestureDetector(
                      onTap: _isSaving || _isCreatingCategory
                          ? null
                          : () => _selectCategory(category),

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.sm,
                        ),

                        decoration: BoxDecoration(
                          color: isSelected ? colors.primary : controlColor,

                          borderRadius: BorderRadius.circular(
                            AppRadii.selectedTab,
                          ),

                          border: Border.all(
                            color: isSelected ? colors.primary : categoryBorder,
                          ),
                        ),

                        child: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            if (isSelected) ...[
                              Icon(
                                Icons.check,
                                size: 15,
                                color: colors.onPrimary,
                              ),

                              const SizedBox(width: AppSpacing.xs),
                            ],

                            Text(
                              categoryLabels[category] ?? category,

                              style: TextStyle(
                                fontSize: 13,

                                color: isSelected
                                    ? colors.onPrimary
                                    : categoryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // DATE AND TIME
                // ==========================================
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // DUE DATE
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(translations.dueDate),

                          const SizedBox(height: AppSpacing.sm),

                          SizedBox(
                            width: double.infinity,

                            child: OutlinedButton(
                              style: _dateTimeButtonStyle(
                                colors: colors,
                                semantic: semantic,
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

                    const SizedBox(width: AppSpacing.md),

                    // OPTIONAL DUE TIME
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(translations.dueTime),

                          const SizedBox(height: AppSpacing.sm),

                          SizedBox(
                            width: double.infinity,

                            child: OutlinedButton(
                              style: _dateTimeButtonStyle(
                                colors: colors,
                                semantic: semantic,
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

                const SizedBox(height: AppSpacing.xl),

                // ==========================================
                // LOCAL REMINDER
                // ==========================================
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),

                  decoration: BoxDecoration(
                    color: controlColor,

                    borderRadius: BorderRadius.circular(AppRadii.input),
                  ),

                  child: Row(
                    children: [
                      Icon(
                        Icons.notifications_active_outlined,
                        color: colors.primary,
                        size: 23,
                      ),

                      const SizedBox(width: AppSpacing.md),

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

                        activeThumbColor: colors.onPrimary,
                        activeTrackColor: colors.primary,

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

                const SizedBox(height: AppSpacing.xxl),

                // ==========================================
                // SAVE TASK / SAVE CHANGES
                // ==========================================
                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    onPressed: _isSaving || _isCreatingCategory
                        ? null
                        : _saveTask,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      elevation: 3,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                    ),

                    child: _isSaving
                        ? SizedBox(
                            width: AppSpacing.xxl,
                            height: AppSpacing.xxl,

                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.primary,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              const Icon(Icons.check),

                              const SizedBox(width: AppSpacing.sm),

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

                // ==========================================
                // DELETE TASK — EDIT MODE ONLY
                // ==========================================
                if (_isEditing) ...[
                  const SizedBox(height: AppSpacing.md),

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
                          borderRadius: BorderRadius.circular(AppRadii.pill),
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

  // ==========================================
  // SELECT DUE DATE
  // ==========================================

  Future<void> _selectDate() async {
    final today = DateUtils.dateOnly(DateTime.now());

    final initialDate = _selectedDate.isBefore(today) ? today : _selectedDate;

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: DateTime(2100, 12, 31),
    );

    if (!mounted || date == null) return;

    setState(() {
      _selectedDate = DateUtils.dateOnly(date);
    });
  }

  // ==========================================
  // SELECT OPTIONAL DUE TIME
  // ==========================================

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

  // ==========================================
  // CREATE OR UPDATE TASK
  // ==========================================

  Future<void> _saveTask() async {
    // Prevent duplicate submissions.
    if (_isSaving || _isCreatingCategory) return;

    // Validate the form.
    if (!_formKey.currentState!.validate()) return;

    // Validate the selected due date.
    final today = DateUtils.dateOnly(DateTime.now());
    final selectedDate = DateUtils.dateOnly(_selectedDate);

    // Allow existing overdue tasks to retain
    // their original date.
    final isExistingOverdueDate =
        widget.task != null &&
        DateUtils.isSameDay(selectedDate, widget.task!.dueDate.toLocal());

    if (selectedDate.isBefore(today) && !isExistingOverdueDate) {
      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.pastDateError)));

      return;
    }

    // Hide the keyboard.
    FocusScope.of(context).unfocus();

    final description = _taskDescription.trim();

    // Preserve the existing task ID when editing.
    // Completion is managed independently by the repository.
    final task = Task(
      id: widget.task?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),

      title: _taskTitle.trim(),

      description: description.isEmpty ? null : description,

      priority: _selectedPriority,
      category: _selectedCategory,
      dueDate: _selectedDate,
      dueTime: _selectedTime,
      reminder: _reminderEnabled,
    );

    setState(() {
      _isSaving = true;
    });

    try {
      if (_isEditing) {
        // UPDATE EDITABLE TASK DETAILS ONLY
        await _repository.updateTaskDetails(task);

        debugPrint('Task details updated successfully.');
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

  // ==========================================
  // DELETE CONFIRMATION DIALOG
  // ==========================================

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

  // ==========================================
  // DELETE TASK FROM DATABASE
  // ==========================================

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
