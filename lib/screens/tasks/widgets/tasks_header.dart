import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';

class TasksHeader extends StatelessWidget {
  const TasksHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;
    final avatarColor = isDark
        ? colors.surfaceContainerHighest
        : const Color(0xFFE0E0E0);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: colors.surface,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            color: isDark ? avatarColor : Colors.grey.shade300,
            child: const Center(child: Text('img')),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LifeCraft',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  translations.navigation.tasks,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? colors.onSurfaceVariant : Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, size: 27),
          ),

          CircleAvatar(
            radius: 20,
            backgroundColor: avatarColor,
            child: const Icon(Icons.person),
          ),
        ],
      ),
    );
  }
}
