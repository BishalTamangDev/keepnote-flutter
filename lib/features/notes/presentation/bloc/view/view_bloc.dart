import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/usecases/delete_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/fetch_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/set_note_completed_usecase.dart';

part 'view_event.dart';
part 'view_state.dart';

class ViewBloc extends Bloc<ViewEvent, ViewState> {
  ViewBloc({
    required FetchNoteUseCase fetchNote,
    required SetNoteCompletedUseCase setNoteCompleted,
    required DeleteNoteUseCase deleteNote,
  }) : _fetchNote = fetchNote,
       _setNoteCompleted = setNoteCompleted,
       _deleteNote = deleteNote,
       super(ViewLoading()) {
    on<ViewFetchNoteEvent>(_onFetchNote);
    on<ViewToggleCompletedEvent>(_onToggleCompleted);
    on<ViewDeleteNoteEvent>(_onDeleteNote);
  }

  final FetchNoteUseCase _fetchNote;
  final SetNoteCompletedUseCase _setNoteCompleted;
  final DeleteNoteUseCase _deleteNote;

  Future<void> _onFetchNote(
    ViewFetchNoteEvent event,
    Emitter<ViewState> emit,
  ) async {
    final result = await _fetchNote(event.id);
    emit(result.fold((_) => ViewError(), ViewLoaded.new));
  }

  Future<void> _onToggleCompleted(
    ViewToggleCompletedEvent event,
    Emitter<ViewState> emit,
  ) async {
    final completed = !event.note.completed;
    final result = await _setNoteCompleted(event.id, completed: completed);
    result.fold((_) => emit(ViewActionFailure('An error occurred!')), (_) {
      emit(ViewCompletedChanged());
      emit(ViewLoaded(event.note.copyWith(completed: completed)));
    });
  }

  Future<void> _onDeleteNote(
    ViewDeleteNoteEvent event,
    Emitter<ViewState> emit,
  ) async {
    final result = await _deleteNote(event.id);
    emit(
      result.fold(
        (_) => ViewActionFailure("Couldn't delete note."),
        (_) => ViewDeleted(),
      ),
    );
  }
}
