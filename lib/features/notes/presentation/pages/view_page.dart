import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:keepnote/config/routes/app_router.dart';
import 'package:keepnote/core/utils/date_time_extensions.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/presentation/bloc/home/home_bloc.dart';
import 'package:keepnote/features/notes/presentation/bloc/view/view_bloc.dart';
import 'package:keepnote/features/notes/presentation/pages/view_error_page.dart';
import 'package:keepnote/features/notes/presentation/widgets/priority_badge.dart';
import 'package:keepnote/shared/widgets/custom_snackbar_widget.dart';
import 'package:keepnote/shared/widgets/custom_text_widget.dart';

class ViewPage extends StatelessWidget {
  const ViewPage({super.key, required this.noteId});

  final int noteId;

  void _onAction(BuildContext context, ViewState state) {
    switch (state) {
      case ViewCompletedChanged():
        context.read<HomeBloc>().add(const HomeFetchEvent());
      case ViewDeleted():
        context.read<HomeBloc>().add(const HomeFetchEvent());
        context.pop();
      case ViewActionFailure(:final message):
        CustomSnackBarWidget.show(context: context, message: message);
      case ViewLoading() || ViewLoaded() || ViewError():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ViewBloc, ViewState>(
      listenWhen: (previous, current) => current is ViewAction,
      buildWhen: (previous, current) => current is! ViewAction,
      listener: _onAction,
      builder:
          (context, state) => switch (state) {
            ViewError() => const ViewErrorPage(),
            ViewLoaded(:final note) => _NoteDetails(noteId: noteId, note: note),
            ViewLoading() || ViewAction() => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          },
    );
  }
}

class _NoteDetails extends StatelessWidget {
  const _NoteDetails({required this.noteId, required this.note});

  final int noteId;
  final NoteEntity note;

  Future<void> _editNote(BuildContext context) async {
    await context.push(AppRoutes.updateNote(noteId));
    if (!context.mounted) return;
    context.read<ViewBloc>().add(ViewFetchNoteEvent(noteId));
  }

  Future<void> _deleteNote(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const _DeleteNoteDialog(),
    );
    if (confirmed != true || !context.mounted) return;
    context.read<ViewBloc>().add(ViewDeleteNoteEvent(noteId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => context.pop(),
        ),
        elevation: 4,
        title: const CustomTextWidget(
          text: 'Note Details',
          type: CustomTextType.title,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: InkWell(
              onTap: () => _editNote(context),
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: const Icon(Icons.edit),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: InkWell(
              onTap: () => _deleteNote(context),
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: const Icon(Icons.delete_outline),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 12.0,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (note.hasTitle)
                        Expanded(
                          child: CustomTextWidget(
                            text: note.title!,
                            type: CustomTextType.title,
                          ),
                        ),
                      PriorityBadge(priority: note.priority),
                    ],
                  ),
                  CustomTextWidget(
                    text: note.dateTime.formatted,
                    type: CustomTextType.label,
                    opacity: 0.4,
                  ),
                  CustomTextWidget(
                    text: note.description,
                    opacity: 0.6,
                    maxLines: null,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              height: 45.0,
              child: ElevatedButton(
                onPressed:
                    () => context.read<ViewBloc>().add(
                      ViewToggleCompletedEvent(noteId, note),
                    ),
                child: Text(
                  note.completed ? 'Mark as Pending' : 'Mark as Completed',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pops with `true` when the user confirms the deletion.
class _DeleteNoteDialog extends StatelessWidget {
  const _DeleteNoteDialog();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8.0,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextWidget(
            text: 'Delete Note',
            type: CustomTextType.title,
          ),
          const CustomTextWidget(
            text: 'Are you sure you want to delete this note?',
            opacity: 0.5,
          ),
          Row(
            spacing: 8.0,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Yes, Delete'),
                ),
              ),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('No, Keep It'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
