import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/usecases/add_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/fetch_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/update_note_usecase.dart';

part 'add_event.dart';
part 'add_state.dart';

class AddBloc extends Bloc<AddEvent, AddState> {
  AddBloc({
    required FetchNoteUseCase fetchNote,
    required AddNoteUseCase addNote,
    required UpdateNoteUseCase updateNote,
  }) : _fetchNote = fetchNote,
       _addNote = addNote,
       _updateNote = updateNote,
       super(AddInitial()) {
    on<AddFetchNoteEvent>(_onFetchNote);
    on<AddNoteEvent>(_onAddNote);
    on<AddUpdateNoteEvent>(_onUpdateNote);
  }

  final FetchNoteUseCase _fetchNote;
  final AddNoteUseCase _addNote;
  final UpdateNoteUseCase _updateNote;

  Future<void> _onFetchNote(
    AddFetchNoteEvent event,
    Emitter<AddState> emit,
  ) async {
    final result = await _fetchNote(event.id);
    emit(
      result.fold((_) => AddFailure("Couldn't load note."), AddNoteLoaded.new),
    );
  }

  Future<void> _onAddNote(AddNoteEvent event, Emitter<AddState> emit) async {
    final result = await _addNote(event.note);
    emit(
      result.fold(
        (_) => AddFailure("Couldn't add note!"),
        (_) => AddSuccess('Note added successfully.'),
      ),
    );
  }

  Future<void> _onUpdateNote(
    AddUpdateNoteEvent event,
    Emitter<AddState> emit,
  ) async {
    final result = await _updateNote(event.note);
    emit(
      result.fold(
        (_) => AddFailure("Couldn't update note."),
        (_) => AddSuccess('Note updated successfully.'),
      ),
    );
  }
}
