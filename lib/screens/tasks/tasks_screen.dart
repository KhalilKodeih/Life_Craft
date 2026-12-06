import 'dart:async';

import 'package:flutter/material.dart';

import '../../database/repositories/task_repository.dart';
import '../../database/repositories/task_category_repository.dart';
import 'models/task_category_model.dart';
import '../../i18n/strings.g.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';

import 'models/task_model.dart';
import 'task_details_screen.dart';
import 'utils/task_sorter.dart';

import 'widgets/add_task_button.dart';
import 'widgets/add_task_sheet.dart';
import 'widgets/task_filter_sheet.dart';
import 'widgets/task_deletion.dart';
import 'widgets/task_filters.dart';
import 'widgets/task_search_field.dart';
import 'widgets/tasks_header.dart';
import 'widgets/task_card.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => TasksPageState();
}

class TasksPageState extends State<TasksPage> with WidgetsBindingObserver {
  // SCREEN-SPECIFIC DIMENSIONS
  static const double _stateVerticalPadding = 40;
  static const double _fabBottomClearance = 100;

  final _repository = TaskRepository();
  final _categoryRepository = TaskCategoryRepository();
  StreamSubscription<List<TaskCategory>>? _categorySubscription;
  List<String> _customCategories = [];
  String _selectedCategory = 'All';

  Future<void> _loadCategories() async {
    try {
      final categories = await _categoryRepository.getAllCategories();
      if (!mounted) return;
      setState(
        () => _customCategories = categories.map((c) => c.name).toList(),
      );
    } catch (error) {
      debugPrint('Category load failed: $error');
    }
  }

  StreamSubscription<List<Task>>? _taskSubscription;

  // Automatic time refresh.
  Timer? _refreshTimer;

  List<Task> _tasks = [];

  final Set<String> _updatingTaskIds = {};

  String _selectedFilter = 'Today';
  String _selectedPriority = 'All';
  DateTimeRange? _selectedDateRange;
  String _searchQuery = '';

  bool _isLoading = true;
  bool _hasError = false;
  bool _isTaskSheetOpen = false;

  int _loadGeneration = 0;

  Future<void> openReminderTask(String id) async {
    Task? task;
    try {
      task = await _repository.getTaskById(id);
    } catch (error) {
      debugPrint('Failed to open reminder task $id: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(Translations.of(context).tasks.taskLoadError)),
        );
      }
      return;
    }

    if (!mounted) return;
    if (task == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(Translations.of(context).tasks.reminderTaskMissing),
        ),
      );
      return;
    }

    await _openTaskDetails(task);
  }

  Future<void> _openTaskDetails(Task task) => Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => TaskDetailsPage(task: task, onEdit: _showEditTaskSheet),
    ),
  );

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _loadTasks();
    _categorySubscription = _categoryRepository.watchCategories().listen((
      categories,
    ) {
      if (!mounted) return;
      setState(
        () => _customCategories = categories.map((c) => c.name).toList(),
      );
    }, onError: (Object error) => debugPrint('Category stream failed: $error'));
    _loadCategories();
    _startRefreshTimer();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    _refreshTimer?.cancel();
    _taskSubscription?.cancel();
    _categorySubscription?.cancel();

    super.dispose();
  }

  // ==========================================
  // AUTOMATIC TIME AND LIFECYCLE REFRESH
  // ==========================================

  void _startRefreshTimer() {
    // Prevent multiple timers from running.
    _refreshTimer?.cancel();

    _refreshTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      if (_tasks.isEmpty || _isLoading || _hasError) {
        return;
      }

      // Recalculate time-dependent task status.
      setState(() {});
    });
  }

  void _stopRefreshTimer() {
    _refreshTimer?.cancel();
    _refreshTimer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (!mounted) return;

      // Refresh immediately after returning to the app.
      setState(() {});

      _startRefreshTimer();
    } else {
      // Avoid unnecessary updates in the background.
      _stopRefreshTimer();
    }
  }

  // ==========================================
  // LOAD AND WATCH TASKS
  // ==========================================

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
          if (!mounted || generation != _loadGeneration) {
            return;
          }

          receivedStreamEvent = true;

          setState(() {
            _tasks = tasks;
            _isLoading = false;
            _hasError = false;
          });
        },

        onError: (Object error) {
          if (!mounted || generation != _loadGeneration) {
            return;
          }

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

  // ==========================================
  // FILTER AND SORT TASKS
  // ==========================================

  Future<void> _showTaskFilters() async {
    FocusScope.of(context).unfocus();

    final selection = await showModalBottomSheet<TaskFilterSelection>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => TaskFilterSheet(
        selection: (
          priority: _selectedPriority,
          category: _selectedCategory,
          dateRange: _selectedDateRange,
        ),
        customCategories: _customCategories,
      ),
    );

    if (!mounted || selection == null) return;
    setState(() {
      _selectedPriority = selection.priority;
      _selectedCategory = selection.category;
      _selectedDateRange = selection.dateRange;
      if (_selectedDateRange != null) _selectedFilter = 'All';
    });
  }

  List<Task> _getFilteredTasks(BuildContext context) {
    final translations = Translations.of(context).tasks;

    final today = DateUtils.dateOnly(DateTime.now());

    final query = _searchQuery.trim().toLowerCase();
    final range = _selectedDateRange;

    // Map stored categories to translated labels.
    final categoryLabels = {
      'work': translations.categories.work,
      'study': translations.categories.study,
      'health': translations.categories.health,
      'personal': translations.categories.personal,
      'other': translations.categories.other,
    };

    final filteredTasks = _tasks.where((task) {
      final taskDate = DateUtils.dateOnly(task.dueDate.toLocal());

      if (range != null &&
          (taskDate.isBefore(range.start) || taskDate.isAfter(range.end))) {
        return false;
      }

      // STATUS FILTER
      bool matchesStatus = true;

      switch (_selectedFilter) {
        case 'Today':
          // Include today's tasks and pending overdue tasks.
          matchesStatus = !taskDate.isAfter(today);
          break;

        case 'Upcoming':
          matchesStatus = taskDate.isAfter(today);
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

      final matchesCategory =
          _selectedCategory == 'All' ||
          taskCategory == _selectedCategory.trim().toLowerCase();
      return matchesStatus &&
          matchesPriority &&
          matchesSearch &&
          matchesCategory;
    });

    // Apply centralized task sorting.
    return TaskSorter.sortTasks(filteredTasks);
  }

  // ==========================================
  // UPDATE TASK COMPLETION
  // ==========================================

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

  Future<void> _deleteTaskFromCard(Task task) async {
    if (_isTaskSheetOpen || !_updatingTaskIds.add(task.id)) return;

    try {
      await deleteTaskFromCard(context, _repository, task);
    } finally {
      _updatingTaskIds.remove(task.id);
    }
  }

  // ==========================================
  // BUILD SCREEN
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;

    // CENTRALIZED THEME
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const TasksHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: AppSpacing.md),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            translations.myTasks,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        FilledButton.tonalIcon(
                          onPressed: _showTaskFilters,
                          icon: Badge(
                            isLabelVisible:
                                _selectedPriority != 'All' ||
                                _selectedCategory != 'All' ||
                                _selectedDateRange != null,
                            child: const Icon(Icons.tune),
                          ),
                          label: Text(translations.filters.title),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // SEARCH FIELD
                    TaskSearchField(
                      onChanged: (query) {
                        setState(() {
                          _searchQuery = query;
                        });
                      },
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // STATUS FILTER
                    TaskStatusFilter(
                      selectedFilter: _selectedFilter,

                      onSelected: (filter) {
                        setState(() {
                          _selectedFilter = filter;
                          if (filter != 'All') _selectedDateRange = null;
                        });
                      },
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // TASK LIST
                    _buildTaskList(context),

                    // Prevent the floating action button
                    // from covering the last task.
                    const SizedBox(height: _fabBottomClearance),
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

  // ==========================================
  // BUILD TASK LIST
  // ==========================================

  Widget _buildTaskList(BuildContext context) {
    final translations = Translations.of(context).tasks;
    final colors = Theme.of(context).colorScheme;

    // LOADING STATE
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: _stateVerticalPadding),

        child: Center(child: CircularProgressIndicator()),
      );
    }

    // ERROR STATE
    if (_hasError) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: _stateVerticalPadding),

        child: Center(
          child: Column(
            children: [
              Icon(Icons.error_outline, size: 48, color: colors.error),

              const SizedBox(height: AppSpacing.lg),

              Text(
                translations.taskLoadError,

                textAlign: TextAlign.center,

                style: TextStyle(color: colors.onSurfaceVariant),
              ),

              const SizedBox(height: AppSpacing.md),

              TextButton(
                onPressed: _loadTasks,
                child: Text(translations.retry),
              ),
            ],
          ),
        ),
      );
    }

    // Apply all filters and sorting.
    final filteredTasks = _getFilteredTasks(context);

    // EMPTY DATABASE OR NO MATCHING TASKS
    if (filteredTasks.isEmpty) {
      final hasNoTasks = _tasks.isEmpty;

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: _stateVerticalPadding),

        child: Center(
          child: Column(
            children: [
              Icon(
                hasNoTasks ? Icons.assignment_outlined : Icons.search_off,

                size: 64,
                color: colors.onSurfaceVariant,
              ),

              const SizedBox(height: AppSpacing.lg),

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

              const SizedBox(height: AppSpacing.sm),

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

    // DISPLAY FILTERED AND SORTED TASKS
    return Column(
      children: filteredTasks.map((task) {
        return TaskCard(
          key: ValueKey(task.id),

          task: task,

          // Toggle completion independently.
          onToggle: () => _toggleTask(task.id),
          onEdit: () => _showEditTaskSheet(task),
          onDelete: () => _deleteTaskFromCard(task),

          onTap: () => _openTaskDetails(task),
        );
      }).toList(),
    );
  }

  // ==========================================
  // OPEN ADD TASK SHEET
  // ==========================================

  Future<void> _showAddTaskSheet() async {
    // Prevent multiple sheets from opening.
    if (_isTaskSheetOpen) return;

    _isTaskSheetOpen = true;

    FocusScope.of(context).unfocus();

    try {
      final savedTitle = await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppColors.transparent,

        builder: (_) => const AddTaskSheet(),
      );

      if (!mounted) return;
      await _loadCategories();
      if (!mounted || savedTitle == null) return;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(translations.taskSaved(title: savedTitle))),
      );
    } finally {
      _isTaskSheetOpen = false;
    }
  }

  // ==========================================
  // OPEN EDIT TASK SHEET
  // ==========================================

  Future<TaskEditResult?> _showEditTaskSheet(Task task) async {
    // Prevent duplicate sheets and conflicting updates.
    if (_isTaskSheetOpen || _updatingTaskIds.contains(task.id)) {
      return null;
    }

    _isTaskSheetOpen = true;

    FocusScope.of(context).unfocus();

    try {
      // Retrieve the latest task data before editing.
      final latestTask = await _repository.getTaskById(task.id);

      if (!mounted) return null;

      if (latestTask == null) {
        throw StateError('Task not found.');
      }

      final result = await showModalBottomSheet<TaskEditResult>(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppColors.transparent,

        // Prevent accidental dismissal.
        isDismissible: false,
        enableDrag: false,

        builder: (_) => AddTaskSheet(task: latestTask),
      );

      if (mounted && result != TaskEditResult.deleted) await _loadCategories();
      // No manual task refresh is required.
      // The database stream handles updates and deletions.
      return result;
    } catch (error) {
      debugPrint('Failed to open task editor: $error');

      if (!mounted) return null;

      final translations = Translations.of(context).tasks;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(translations.taskLoadError)));
      return null;
    } finally {
      _isTaskSheetOpen = false;
    }
  }
}
