import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/entities/note_priority.dart';
import 'package:keepnote/features/notes/presentation/bloc/add/add_bloc.dart';
import 'package:keepnote/features/notes/presentation/bloc/home/home_bloc.dart';
import 'package:keepnote/shared/widgets/custom_snackbar_widget.dart';
import 'package:keepnote/shared/widgets/custom_text_widget.dart';

/// Form that adds a new note, or updates the note with [noteId] when given.
class AddPage extends StatefulWidget {
  const AddPage({super.key, this.noteId});

  final int? noteId;

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  NotePriority _priority = NotePriority.normal;
  bool _completed = false;

  bool get _isUpdating => widget.noteId != null;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _clearForm() {
    setState(() {
      _titleController.clear();
      _descriptionController.clear();
      _priority = NotePriority.normal;
    });
  }

  void _fillForm(NoteEntity note) {
    setState(() {
      _titleController.text = note.title ?? '';
      _descriptionController.text = note.description;
      _priority = note.priority;
      _completed = note.completed;
    });
  }

  /// Clears a new note, or restores the saved values of an existing one.
  void _undo() {
    final noteId = widget.noteId;
    if (noteId == null) {
      _clearForm();
    } else {
      context.read<AddBloc>().add(AddFetchNoteEvent(noteId));
    }
  }

  void _submit() {
    if (_descriptionController.text.isEmpty) {
      CustomSnackBarWidget.show(
        context: context,
        message: 'Description must be provided.',
      );
      return;
    }

    final note = NoteEntity(
      id: widget.noteId,
      title: _titleController.text,
      description: _descriptionController.text,
      priority: _priority,
      completed: _completed,
      dateTime: DateTime.now(),
    );

    context.read<AddBloc>().add(
      _isUpdating ? AddUpdateNoteEvent(note) : AddNoteEvent(note),
    );
  }

  void _onStateChanged(BuildContext context, AddState state) {
    switch (state) {
      case AddInitial():
        break;
      case AddNoteLoaded(:final note):
        _fillForm(note);
      case AddSuccess(:final message):
        CustomSnackBarWidget.show(context: context, message: message);
        context.read<HomeBloc>().add(const HomeFetchEvent());
        if (!_isUpdating) _clearForm();
      case AddFailure(:final message):
        CustomSnackBarWidget.show(context: context, message: message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddBloc, AddState>(
      listener: _onStateChanged,
      child: Scaffold(
        appBar: AppBar(
          elevation: 4,
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
          title: CustomTextWidget(
            text: _isUpdating ? 'Update Note' : 'Add New Note',
            type: CustomTextType.title,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: IconButton(onPressed: _undo, icon: const Icon(Icons.undo)),
            ),
          ],
        ),
        backgroundColor: Theme.of(context).canvasColor,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 12.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                decoration: _inputDecoration('Title'),
              ),
              _PriorityField(
                value: _priority,
                onChanged: (priority) => setState(() => _priority = priority),
              ),
              Expanded(
                child: Column(
                  children: [
                    const Divider(height: 0, thickness: 0),
                    Expanded(
                      child: TextField(
                        controller: _descriptionController,
                        maxLines: null,
                        minLines: 1,
                        decoration: _inputDecoration('Description'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
          child: SizedBox(
            height: 45.0,
            child: ElevatedButton(
              onPressed: _submit,
              child: Text(_isUpdating ? 'Update' : 'Add'),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      border: InputBorder.none,
      filled: true,
      fillColor: Colors.transparent,
    );
  }
}

class _PriorityField extends StatelessWidget {
  const _PriorityField({required this.value, required this.onChanged});

  final NotePriority value;
  final ValueChanged<NotePriority> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 14.0),
          child: Text('Priority'),
        ),
        SizedBox(
          width: 100.0,
          child: DropdownButton<NotePriority>(
            isExpanded: true,
            underline: const SizedBox.shrink(),
            value: value,
            items: [
              for (final priority in NotePriority.values)
                DropdownMenuItem(
                  value: priority,
                  child: CustomTextWidget(
                    text: priority.title,
                    type: CustomTextType.label,
                  ),
                ),
            ],
            onChanged: (priority) {
              if (priority != null) onChanged(priority);
            },
          ),
        ),
      ],
    );
  }
}
