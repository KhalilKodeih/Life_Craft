import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class TaskStatusFilter extends StatelessWidget {
  const TaskStatusFilter({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });
  final String selectedFilter;
  final ValueChanged<String> onSelected;
  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).tasks.filters;
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final labels = {'Today': t.today, 'All': t.all, 'Upcoming': t.upcoming};
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: semantic.searchSurface,
        borderRadius: BorderRadius.circular(AppRadii.tab),
      ),
      child: Row(
        children: labels.entries.map((entry) {
          final selected = selectedFilter == entry.key;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(entry.key),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.md,
                  horizontal: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: selected ? colors.primaryContainer : null,
                  borderRadius: BorderRadius.circular(AppRadii.selectedTab),
                ),
                child: Text(
                  entry.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                    color: selected
                        ? colors.onPrimaryContainer
                        : colors.onSurfaceVariant,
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
  final String selectedPriority;
  final ValueChanged<String> onSelected;
  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).tasks.filters;
    return _FilterChips(
      labels: {
        'All': t.all,
        'High Priority': t.highPriority,
        'Medium Priority': t.mediumPriority,
        'Low Priority': t.lowPriority,
      },
      selected: selectedPriority,
      onSelected: onSelected,
    );
  }
}

class TaskCategoryFilter extends StatelessWidget {
  const TaskCategoryFilter({
    super.key,
    required this.selectedCategory,
    required this.customCategories,
    required this.onSelected,
  });
  final String selectedCategory;
  final List<String> customCategories;
  final ValueChanged<String> onSelected;
  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).tasks;
    final colors = Theme.of(context).colorScheme;
    final labels = {
      'All': t.filters.all,
      'Work': t.categories.work,
      'Study': t.categories.study,
      'health': t.categories.health,
      'Personal': t.categories.personal,
      'Other': t.categories.other,
      for (final name in customCategories) name: name,
    };
    final options = {
      ...labels,
      if (!labels.containsKey(selectedCategory))
        selectedCategory: selectedCategory,
    };

    return InputDecorator(
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCategory,
          isExpanded: true,
          menuMaxHeight: 320,
          icon: Icon(Icons.keyboard_arrow_down, color: colors.onSurfaceVariant),
          items: [
            for (final option in options.entries)
              DropdownMenuItem(
                value: option.key,
                child: Text(option.value, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (value) {
            if (value != null) onSelected(value);
          },
        ),
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.labels,
    required this.selected,
    required this.onSelected,
  });
  final Map<String, String> labels;
  final String selected;
  final ValueChanged<String> onSelected;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final entries = labels.entries.toList();
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: entries.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final entry = entries[index];
          final isSelected = selected == entry.key;
          return GestureDetector(
            onTap: () => onSelected(entry.key),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : colors.surface,
                borderRadius: BorderRadius.circular(AppRadii.selectedTab),
                border: Border.all(
                  color: isSelected ? colors.primary : colors.outline,
                ),
              ),
              child: Text(
                entry.value,
                style: TextStyle(
                  fontSize: 13,
                  color: isSelected
                      ? colors.onPrimary
                      : colors.onSurfaceVariant,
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
