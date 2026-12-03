import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';
import 'task_filters.dart';

typedef TaskFilterSelection = ({
  String priority,
  String category,
  DateTimeRange? dateRange,
});

class TaskFilterSheet extends StatefulWidget {
  const TaskFilterSheet({
    super.key,
    required this.selection,
    required this.customCategories,
  });

  final TaskFilterSelection selection;
  final List<String> customCategories;

  @override
  State<TaskFilterSheet> createState() => _TaskFilterSheetState();
}

class _TaskFilterSheetState extends State<TaskFilterSheet> {
  late String _priority = widget.selection.priority;
  late String _category = widget.selection.category;
  late DateTimeRange? _dateRange = widget.selection.dateRange;

  Future<void> _pickDateRange() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100, 12, 31),
      initialDateRange: _dateRange,
    );
    if (!mounted || range == null) return;
    setState(() => _dateRange = range);
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;
    final filters = translations.filters;
    final material = MaterialLocalizations.of(context);
    final range = _dateRange;
    final rangeLabel = range == null
        ? filters.selectDateRange
        : filters.dateRangeValue(
            start: material.formatShortDate(range.start),
            end: material.formatShortDate(range.end),
          );

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(filters.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xl),
            Text(translations.priority),
            const SizedBox(height: AppSpacing.sm),
            TaskPriorityFilter(
              selectedPriority: _priority,
              onSelected: (priority) => setState(() => _priority = priority),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(translations.category),
            const SizedBox(height: AppSpacing.sm),
            TaskCategoryFilter(
              selectedCategory: _category,
              customCategories: widget.customCategories,
              onSelected: (category) => setState(() => _category = category),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(filters.dueDateRange),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDateRange,
                    icon: const Icon(Icons.date_range_outlined),
                    label: Text(rangeLabel),
                  ),
                ),
                if (range != null)
                  IconButton(
                    tooltip: filters.clearDateRange,
                    onPressed: () => setState(() => _dateRange = null),
                    icon: const Icon(Icons.close),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                TextButton(
                  onPressed: () => setState(() {
                    _priority = 'All';
                    _category = 'All';
                    _dateRange = null;
                  }),
                  child: Text(filters.reset),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context)
                      .pop<TaskFilterSelection>((
                        priority: _priority,
                        category: _category,
                        dateRange: _dateRange,
                      )),
                  child: Text(filters.apply),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
