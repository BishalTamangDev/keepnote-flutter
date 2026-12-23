part of 'add_bloc.dart';

@immutable
sealed class AddEvent {
  const AddEvent();
}

/// Loads an existing note into the form.
final class AddFetchNoteEvent extends AddEvent {
  const AddFetchNoteEvent(this.id);

  final int id;
}

final class AddNoteEvent extends AddEvent {
  const AddNoteEvent(this.note);

  final NoteEntity note;
}

final class AddUpdateNoteEvent extends AddEvent {
  const AddUpdateNoteEvent(this.note);

  final NoteEntity note;
}
