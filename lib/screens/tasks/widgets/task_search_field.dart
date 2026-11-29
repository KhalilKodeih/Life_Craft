import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

class TaskSearchField extends StatelessWidget {
  const TaskSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context).tasks;
    final colors = Theme.of(context).colorScheme;

    return TextField(
      decoration: InputDecoration(
        hintText: translations.searchHint,
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: colors.brightness == Brightness.dark
            ? colors.surfaceContainerHighest
            : AppColors.searchSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
