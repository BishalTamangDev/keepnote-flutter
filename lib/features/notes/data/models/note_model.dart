import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/entities/note_priority.dart';

/// A [NoteEntity] that can be converted to and from a database row.
class NoteModel extends NoteEntity {
  const NoteModel({
    super.id,
    super.title,
    required super.description,
    super.priority,
    super.completed,
    required super.dateTime,
  });

  factory NoteModel.fromEntity(NoteEntity entity) {
    return NoteModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      priority: entity.priority,
      completed: entity.completed,
      dateTime: entity.dateTime,
    );
  }

  factory NoteModel.fromMap(Map<String, Object?> map) {
    return NoteModel(
      id: map['id'] as int?,
      title: map['title'] as String?,
      description: map['description'] as String? ?? '',
      priority: NotePriority.fromTitle(map['priority'] as String?),
      completed: map['completed'] == 1,
      dateTime:
          DateTime.tryParse(map['date_time'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  /// Omits `id`, which the database generates and never changes.
  Map<String, Object?> toMap() {
    return {
      'title': title ?? '',
      'description': description,
      'priority': priority.title,
      'completed': completed ? 1 : 0,
      'date_time': dateTime.toString(),
    };
  }
}
