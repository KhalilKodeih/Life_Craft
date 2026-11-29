import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

class TaskStatusFilter extends StatelessWidget {
  const TaskStatusFilter({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  static const _filters = ['Today', 'All', 'Upcoming', 'Completed'];

  final String selectedFilter;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks.filters;

    final filterLabels = {
      'Today': translations.today,
      'All': translations.all,
      'Upcoming': translations.upcoming,
      'Completed': translations.completed,
    };

    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;

    final selectedTextColor = isDark
        ? colors.onPrimaryContainer
        : AppColors.primary;

    final unselectedTextColor = isDark
        ? colors.onSurfaceVariant
        : Colors.black87;

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : AppColors.searchSurface,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: _filters.map((filter) {
          final bool isSelected = selectedFilter == filter;

          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(filter),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 2,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark ? colors.primaryContainer : AppColors.surface)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  filterLabels[filter] ?? filter,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected ? selectedTextColor : unselectedTextColor,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class TaskPriorityFilter extends StatelessWidget {
  const TaskPriorityFilter({
    super.key,
    required this.selectedPriority,
    required this.onSelected,
  });

  static const _priorities = [
    'All',
    'High Priority',
    'Medium Priority',
    'Low Priority',
  ];

  final String selectedPriority;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks.filters;

    final priorityLabels = {
      'All': translations.all,
      'High Priority': translations.highPriority,
      'Medium Priority': translations.mediumPriority,
      'Low Priority': translations.lowPriority,
    };

    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;

    final unselectedBorder = isDark
        ? colors.outlineVariant
        : const Color(0xFFE2E2ED);

    final unselectedText = isDark
        ? colors.onSurfaceVariant
        : const Color(0xFF454554);

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _priorities.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final priority = _priorities[index];
          final isSelected = selectedPriority == priority;

          return GestureDetector(
            onTap: () => onSelected(priority),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : colors.surface,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected ? AppColors.primary : unselectedBorder,
                ),
              ),
              child: Text(
                priorityLabels[priority] ?? priority,
                style: TextStyle(
                  fontSize: 13,
                  color: isSelected ? Colors.white : unselectedText,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
