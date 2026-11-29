import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

class AddTaskButton extends StatelessWidget {
  const AddTaskButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 4,
      icon: const Icon(Icons.add, size: 26),
      label: Text(
        translations.tasks.addTask,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
