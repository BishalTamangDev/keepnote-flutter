import 'package:keepnote/features/notes/domain/entities/note_priority.dart';

class NoteEntity {
  const NoteEntity({
    this.id,
    this.title,
    required this.description,
    this.priority = NotePriority.normal,
    this.completed = false,
    required this.dateTime,
  });

  final int? id;
  final String? title;
  final String description;
  final NotePriority priority;
  final bool completed;
  final DateTime dateTime;

  bool get hasTitle => title?.isNotEmpty ?? false;

  NoteEntity copyWith({bool? completed}) {
    return NoteEntity(
      id: id,
      title: title,
      description: description,
      priority: priority,
      completed: completed ?? this.completed,
      dateTime: dateTime,
    );
  }

  @override
  String toString() =>
      'NoteEntity(id: $id, title: $title, description: $description, '
      'priority: $priority, completed: $completed, dateTime: $dateTime)';
}
