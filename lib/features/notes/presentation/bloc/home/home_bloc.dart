import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/usecases/fetch_all_notes_usecase.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required FetchAllNotesUseCase fetchAllNotes})
    : _fetchAllNotes = fetchAllNotes,
      super(const HomeLoading()) {
    on<HomeFetchEvent>(_onFetch);
  }

  final FetchAllNotesUseCase _fetchAllNotes;

  Future<void> _onFetch(HomeFetchEvent event, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    final result = await _fetchAllNotes();
    emit(
      result.fold(
        (_) => const HomeError(),
        (notes) => notes.isEmpty ? const HomeEmpty() : HomeLoaded(notes),
      ),
    );
  }
}
