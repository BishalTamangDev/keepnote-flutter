part of 'view_bloc.dart';

// Constructors are deliberately not const: bloc skips a state identical to the
// current one, which would swallow a repeated action.
@immutable
sealed class ViewState {}

final class ViewLoading extends ViewState {}

final class ViewLoaded extends ViewState {
  ViewLoaded(this.note);

  final NoteEntity note;
}

final class ViewError extends ViewState {}

/// One-off states that are listened to, but never rebuild the page.
sealed class ViewAction extends ViewState {}

final class ViewCompletedChanged extends ViewAction {}

final class ViewDeleted extends ViewAction {}

final class ViewActionFailure extends ViewAction {
  ViewActionFailure(this.message);

  final String message;
}
