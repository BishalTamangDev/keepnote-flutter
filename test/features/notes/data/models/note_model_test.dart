import 'package:flutter_test/flutter_test.dart';
import 'package:keepnote/features/notes/data/models/note_model.dart';
import 'package:keepnote/features/notes/domain/entities/note_priority.dart';

void main() {
  // The shape of rows already stored on users' devices.
  const row = <String, Object?>{
    'title': 'Groceries',
    'description': 'Milk',
    'priority': 'High',
    'completed': 1,
    'date_time': '2025-04-11 09:05:03.000',
  };

  test('reads an existing database row', () {
    final note = NoteModel.fromMap({'id': 7, ...row});

    expect(note.id, 7);
    expect(note.title, 'Groceries');
    expect(note.description, 'Milk');
    expect(note.priority, NotePriority.high);
    expect(note.completed, isTrue);
    expect(note.dateTime, DateTime(2025, 4, 11, 9, 5, 3));
  });

  test('writes the same columns it reads, without the id', () {
    expect(NoteModel.fromMap({'id': 7, ...row}).toMap(), row);
  });

  test('falls back to normal priority for unknown values', () {
    final note = NoteModel.fromMap({...row, 'priority': 'Urgent'});

    expect(note.priority, NotePriority.normal);
  });
}
