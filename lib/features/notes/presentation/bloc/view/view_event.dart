part of 'view_bloc.dart';

@immutable
sealed class ViewEvent {
  const ViewEvent(this.id);

  final int id;
}

final class ViewFetchNoteEvent extends ViewEvent {
  const ViewFetchNoteEvent(super.id);
}

final class ViewToggleCompletedEvent extends ViewEvent {
  const ViewToggleCompletedEvent(super.id, this.note);

  /// The note as currently displayed.
  final NoteEntity note;
}

final class ViewDeleteNoteEvent extends ViewEvent {
  const ViewDeleteNoteEvent(super.id);
}
