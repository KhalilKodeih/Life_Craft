import 'package:flutter/material.dart';

import '../../../database/repositories/task_repository.dart';
import '../../../i18n/strings.g.dart';
import '../models/task_model.dart';

Future<bool> confirmTaskDeletion(BuildContext context) async {
  FocusScope.of(context).unfocus();
  final translations = Translations.of(context).tasks;
  final colors = Theme.of(context).colorScheme;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: Icon(Icons.delete_outline, color: colors.error, size: 36),
      title: Text(translations.deleteConfirmationTitle),
      content: Text(translations.deleteConfirmationMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(translations.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: Text(translations.delete),
        ),
      ],
    ),
  );

  return confirmed == true;
}

Future<void> deleteTaskFromCard(
  BuildContext context,
  TaskRepository repository,
  Task task,
) async {
  final confirmed = await confirmTaskDeletion(context);
  if (!context.mounted || !confirmed) return;

  try {
    await repository.deleteTask(task.id);
    if (!context.mounted) return;

    final translations = Translations.of(context).tasks;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(translations.taskDeleted(title: task.title))),
    );
  } catch (error) {
    debugPrint('Task deletion failed: $error');
    if (!context.mounted) return;

    final translations = Translations.of(context).tasks;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(translations.taskDeleteError)),
    );
  }
}
