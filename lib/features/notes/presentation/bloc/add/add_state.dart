part of 'add_bloc.dart';

// Constructors are deliberately not const: bloc skips a state identical to the
// current one, which would swallow a repeated success or failure.
@immutable
sealed class AddState {}

final class AddInitial extends AddState {}

final class AddNoteLoaded extends AddState {
  AddNoteLoaded(this.note);

  final NoteEntity note;
}

final class AddSuccess extends AddState {
  AddSuccess(this.message);

  final String message;
}

final class AddFailure extends AddState {
  AddFailure(this.message);

  final String message;
}
