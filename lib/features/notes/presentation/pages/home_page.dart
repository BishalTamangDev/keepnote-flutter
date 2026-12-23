import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:keepnote/config/routes/app_router.dart';
import 'package:keepnote/features/notes/presentation/bloc/home/home_bloc.dart';
import 'package:keepnote/features/notes/presentation/widgets/empty_view.dart';
import 'package:keepnote/features/notes/presentation/widgets/error_view.dart';
import 'package:keepnote/features/notes/presentation/widgets/loading_view.dart';
import 'package:keepnote/features/notes/presentation/widgets/note_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('All Notes', style: theme.textTheme.titleMedium),
        elevation: 4,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              onPressed: () => context.push(AppRoutes.addNote),
              icon: const Icon(Icons.add),
            ),
          ),
        ],
      ),
      backgroundColor: theme.canvasColor,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder:
            (context, state) => switch (state) {
              HomeLoading() => const LoadingView(),
              HomeEmpty() => const EmptyView(),
              HomeError() => const ErrorView(error: 'An error occurred!'),
              HomeLoaded(:final notes) => ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                itemCount: notes.length,
                itemBuilder: (context, index) => NoteWidget(note: notes[index]),
                separatorBuilder:
                    (context, index) => const SizedBox(height: 16.0),
              ),
            },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<HomeBloc>().add(const HomeFetchEvent()),
        child: const Icon(Icons.refresh_outlined),
      ),
    );
  }
}
