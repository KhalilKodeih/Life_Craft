import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';

import 'widgets/add_task_button.dart';
import 'widgets/add_task_sheet.dart';
import 'widgets/task_filters.dart';
import 'widgets/task_search_field.dart';
import 'widgets/tasks_header.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  String _selectedFilter = 'Today';
  String _selectedPriority = 'All';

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

                    const TaskSearchField(),

                    const SizedBox(height: 22),

                    TaskStatusFilter(
                      selectedFilter: _selectedFilter,
                      onSelected: (filter) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    TaskPriorityFilter(
                      selectedPriority: _selectedPriority,
                      onSelected: (priority) {
                        setState(() {
                          _selectedPriority = priority;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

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

  Future<void> _showAddTaskSheet() async {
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
  }
}
