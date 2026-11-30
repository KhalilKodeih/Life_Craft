import 'dart:async';

import 'package:flutter/material.dart';

import '../../database/repositories/task_repository.dart';
import '../../i18n/strings.g.dart';

import 'models/task_model.dart';

import 'widgets/add_task_button.dart';
import 'widgets/add_task_sheet.dart';
import 'widgets/task_filters.dart';
import 'widgets/task_search_field.dart';
import 'widgets/tasks_header.dart';
import 'widgets/task_card.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final _repository = TaskRepository();

  StreamSubscription<List<Task>>? _taskSubscription;

  List<Task> _tasks = [];

  final Set<String> _updatingTaskIds = {};

  String _selectedFilter = 'Today';
  String _selectedPriority = 'All';
  String _searchQuery = '';

  bool _isLoading = true;
  bool _hasError = false;
  bool _isTaskSheetOpen = false;

  int _loadGeneration = 0;

  @override
  void initState() {
    super.initState();

    _loadTasks();
  }

  @override
  void dispose() {
    _taskSubscription?.cancel();

    super.dispose();
  }

  // LOAD AND WATCH TASKS
  Future<void> _loadTasks() async {
    final generation = ++_loadGeneration;

    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      await _taskSubscription?.cancel();

      if (!mounted || generation != _loadGeneration) return;

      bool receivedStreamEvent = false;

      // Listen for database changes.
      _taskSubscription = _repository.watchTasks().listen(
        (tasks) {
          if (!mounted || generation != _loadGeneration) return;

          receivedStreamEvent = true;

          setState(() {
            _tasks = tasks;
            _isLoading = false;
            _hasError = false;
          });
        },
        onError: (Object error) {
          if (!mounted || generation != _loadGeneration) return;

          receivedStreamEvent = true;

          debugPrint('Task stream error: $error');

          setState(() {
            _isLoading = false;
            _hasError = true;
          });
        },
      );

      // Retrieve tasks already stored in the database.
      final tasks = await _repository.getAllTasks();

      if (!mounted || generation != _loadGeneration || receivedStreamEvent) {
        return;
      }

      setState(() {
        _tasks = tasks;
        _isLoading = false;
        _hasError = false;
      });

      debugPrint('Loaded ${tasks.length} task(s).');
    } catch (error) {
      debugPrint('Failed to load tasks: $error');

      if (!mounted || generation != _loadGeneration) return;

      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  // FILTER TASKS
  List<Task> _getFilteredTasks(BuildContext context) {
    final translations = Translations.of(context).tasks;

    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final query = _searchQuery.trim().toLowerCase();

    // Map stored categories to translated labels.
    final categoryLabels = {
      'work': translations.categories.work,
      'study': translations.categories.study,
      'health': translations.categories.health,
      'personal': translations.categories.personal,
      'other': translations.categories.other,
    };

    return _tasks.where((task) {
      final localDueDate = task.dueDate.toLocal();

      final taskDate = DateTime(
        localDueDate.year,
        localDueDate.month,
        localDueDate.day,
      );

      // STATUS FILTER
      bool matchesStatus = true;

      switch (_selectedFilter) {
        case 'Today':
          matchesStatus = taskDate == today;
          break;

        case 'Upcoming':
          matchesStatus = taskDate.isAfter(today);
          break;

        case 'Completed':
          matchesStatus = task.isCompleted;
          break;

        case 'All':
          matchesStatus = true;
          break;
      }

      // PRIORITY FILTER
      bool matchesPriority = true;

      final taskPriority = task.priority.trim().toLowerCase();

      switch (_selectedPriority) {
        case 'High Priority':
          matchesPriority = taskPriority == 'high';
          break;

        case 'Medium Priority':
          matchesPriority = taskPriority == 'medium';
          break;

        case 'Low Priority':
          matchesPriority = taskPriority == 'low';
          break;

        case 'All':
          matchesPriority = true;
          break;
      }

      // SEARCH FILTER
      final taskTitle = task.title.toLowerCase();

      final taskDescription = (task.description ?? '').toLowerCase();

      final taskCategory = task.category.trim().toLowerCase();

      final translatedCategory = (categoryLabels[taskCategory] ?? task.category)
          .toLowerCase();

      final matchesSearch =
          query.isEmpty ||
          taskTitle.contains(query) ||
          taskDescription.contains(query) ||
          taskCategory.contains(query) ||
          translatedCategory.contains(query);

      // A task must match all three filters.
      return matchesStatus && matchesPriority && matchesSearch;
    }).toList();
  }

  // UPDATE TASK COMPLETION
  Future<void> _toggleTask(String id) async {
    if (_updatingTaskIds.contains(id) || _isTaskSheetOpen) {
      return;
    }

    _updatingTaskIds.add(id);

    try {
      await _repository.toggleTaskCompletion(id);

      debugPrint('Task completion updated: $id');
    } catch (error) {
      debugPrint('Failed to update task: $error');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.taskUpdateError)));
    } finally {
      _updatingTaskIds.remove(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TasksHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    Text(
                      translations.myTasks,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // SEARCH FIELD
                    TaskSearchField(
                      onChanged: (query) {
                        setState(() {
                          _searchQuery = query;
                        });
                      },
                    ),

                    const SizedBox(height: 22),

                    // STATUS FILTER
                    TaskStatusFilter(
                      selectedFilter: _selectedFilter,
                      onSelected: (filter) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // PRIORITY FILTER
                    TaskPriorityFilter(
                      selectedPriority: _selectedPriority,
                      onSelected: (priority) {
                        setState(() {
                          _selectedPriority = priority;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // TASK LIST
                    _buildTaskList(context),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: AddTaskButton(onPressed: _showAddTaskSheet),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // BUILD TASK LIST
  Widget _buildTaskList(BuildContext context) {
    final translations = Translations.of(context).tasks;
    final colors = Theme.of(context).colorScheme;

    // LOADING STATE
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // ERROR STATE
    if (_hasError) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.error_outline, size: 48, color: colors.error),

              const SizedBox(height: 16),

              Text(
                translations.taskLoadError,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: _loadTasks,
                child: Text(translations.retry),
              ),
            ],
          ),
        ),
      );
    }

    // Apply all filters.
    final filteredTasks = _getFilteredTasks(context);

    // EMPTY DATABASE OR NO MATCHING TASKS
    if (filteredTasks.isEmpty) {
      final hasNoTasks = _tasks.isEmpty;

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Column(
            children: [
              Icon(
                hasNoTasks ? Icons.assignment_outlined : Icons.search_off,
                size: 64,
                color: colors.onSurfaceVariant,
              ),

              const SizedBox(height: 16),

              Text(
                hasNoTasks
                    ? translations.noTasks
                    : translations.noMatchingTasks,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                hasNoTasks
                    ? translations.noTasksDescription
                    : translations.noMatchingTasksDescription,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      );
    }

    // DISPLAY FILTERED TASKS
    return Column(
      children: filteredTasks.map((task) {
        return TaskCard(
          key: ValueKey(task.id),

          task: task,

          // Toggle completion independently.
          onToggle: () => _toggleTask(task.id),

          // Open the Edit Task sheet.
          onTap: () => _showEditTaskSheet(task),
        );
      }).toList(),
    );
  }

  // OPEN ADD TASK SHEET
  Future<void> _showAddTaskSheet() async {
    // Prevent multiple sheets from opening.
    if (_isTaskSheetOpen) return;

    _isTaskSheetOpen = true;

    FocusScope.of(context).unfocus();

    try {
      final savedTitle = await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const AddTaskSheet(),
      );

      if (!mounted || savedTitle == null) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(translations.taskSaved(title: savedTitle))),
      );
    } finally {
      _isTaskSheetOpen = false;
    }
  }

  // OPEN EDIT TASK SHEET
  Future<void> _showEditTaskSheet(Task task) async {
    // Prevent duplicate sheets and conflicting updates.
    if (_isTaskSheetOpen || _updatingTaskIds.contains(task.id)) {
      return;
    }

    _isTaskSheetOpen = true;

    FocusScope.of(context).unfocus();

    try {
      // Retrieve the latest task data before editing.
      final latestTask = await _repository.getTaskById(task.id);

      if (!mounted) return;

      if (latestTask == null) {
        throw StateError('Task not found.');
      }

      await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,

        // Prevent accidental dismissal by dragging
        // or tapping outside the sheet.
        isDismissible: false,
        enableDrag: false,

        builder: (_) => AddTaskSheet(task: latestTask),
      );

      // No manual refresh is required.
      // The database stream handles updates and deletions.
    } catch (error) {
      debugPrint('Failed to open task editor: $error');

      if (!mounted) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.taskLoadError)));
    } finally {
      _isTaskSheetOpen = false;
    }
  }
}
