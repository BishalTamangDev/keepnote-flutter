import 'package:flutter/material.dart';
import 'package:keepnote/features/notes/domain/entities/note_priority.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.priority});

  final NotePriority priority;

  Color get _color => switch (priority) {
    NotePriority.low => Colors.green,
    NotePriority.normal => Colors.orangeAccent,
    NotePriority.high => Colors.redAccent,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        priority.title,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}
