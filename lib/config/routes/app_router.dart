import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:keepnote/config/routes/page_transitions.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';
import 'package:keepnote/features/notes/domain/usecases/add_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/delete_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/fetch_note_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/set_note_completed_usecase.dart';
import 'package:keepnote/features/notes/domain/usecases/update_note_usecase.dart';
import 'package:keepnote/features/notes/presentation/bloc/add/add_bloc.dart';
import 'package:keepnote/features/notes/presentation/bloc/view/view_bloc.dart';
import 'package:keepnote/features/notes/presentation/pages/add_page.dart';
import 'package:keepnote/features/notes/presentation/pages/home_page.dart';
import 'package:keepnote/features/notes/presentation/pages/view_page.dart';
import 'package:keepnote/shared/pages/page_not_found_page.dart';

abstract final class AppRoutes {
  static const String home = '/home';
  static const String addNote = '/note/add';

  static String viewNote(int id) => '/note/view/$id';

  static String updateNote(int id) => '/note/update/$id';
}

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => _buildPage(state, const HomePage()),
      ),
      GoRoute(
        path: '/note',
        pageBuilder:
            (context, state) => _buildPage(state, const PageNotFoundPage()),
        routes: [
          GoRoute(
            path: 'view/:id',
            pageBuilder: (context, state) {
              final id = _noteId(state);
              return _buildPage(
                state,
                id == null ? const PageNotFoundPage() : _viewPage(id),
              );
            },
          ),
          GoRoute(
            path: 'add',
            pageBuilder: (context, state) => _buildPage(state, _addPage()),
          ),
          GoRoute(
            path: 'update/:id',
            pageBuilder: (context, state) {
              final id = _noteId(state);
              return _buildPage(
                state,
                id == null ? const PageNotFoundPage() : _addPage(noteId: id),
              );
            },
          ),
        ],
      ),
    ],
    errorPageBuilder:
        (context, state) => _buildPage(state, const PageNotFoundPage()),
  );

  static int? _noteId(GoRouterState state) =>
      int.tryParse(state.pathParameters['id'] ?? '');

  static Page<void> _buildPage(GoRouterState state, Widget child) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: PageTransitions.immediateTransition,
    );
  }

  static Widget _viewPage(int id) {
    return BlocProvider(
      create: (context) {
        final repository = context.read<NoteRepository>();
        return ViewBloc(
          fetchNote: FetchNoteUseCase(repository),
          setNoteCompleted: SetNoteCompletedUseCase(repository),
          deleteNote: DeleteNoteUseCase(repository),
        )..add(ViewFetchNoteEvent(id));
      },
      child: ViewPage(noteId: id),
    );
  }

  static Widget _addPage({int? noteId}) {
    return BlocProvider(
      create: (context) {
        final repository = context.read<NoteRepository>();
        final bloc = AddBloc(
          fetchNote: FetchNoteUseCase(repository),
          addNote: AddNoteUseCase(repository),
          updateNote: UpdateNoteUseCase(repository),
        );
        if (noteId != null) bloc.add(AddFetchNoteEvent(noteId));
        return bloc;
      },
      child: AddPage(noteId: noteId),
    );
  }
}
