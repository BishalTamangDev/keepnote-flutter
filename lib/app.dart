import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keepnote/config/routes/app_router.dart';
import 'package:keepnote/config/theme/app_theme.dart';
import 'package:keepnote/core/constants/app_constants.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';
import 'package:keepnote/features/notes/domain/usecases/fetch_all_notes_usecase.dart';
import 'package:keepnote/features/notes/presentation/bloc/home/home_bloc.dart';

class KeepNote extends StatelessWidget {
  const KeepNote({super.key, required this.noteRepository});

  final NoteRepository noteRepository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<NoteRepository>.value(
      value: noteRepository,
      child: BlocProvider(
        create:
            (_) =>
                HomeBloc(fetchAllNotes: FetchAllNotesUseCase(noteRepository))
                  ..add(const HomeFetchEvent()),
        child: MaterialApp.router(
          title: AppConstants.appName,
          routerConfig: AppRouter.router,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
