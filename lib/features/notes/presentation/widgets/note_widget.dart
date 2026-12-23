import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keepnote/config/routes/app_router.dart';
import 'package:keepnote/core/utils/date_time_extensions.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/presentation/widgets/priority_badge.dart';
import 'package:keepnote/shared/widgets/custom_text_widget.dart';

class NoteWidget extends StatelessWidget {
  const NoteWidget({super.key, required this.note});

  final NoteEntity note;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(8.0);

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      borderRadius: borderRadius,
      onTap: () => context.push(AppRoutes.viewNote(note.id!)),
      child: Opacity(
        opacity: note.completed ? 0.3 : 1,
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                spreadRadius: 0.5,
                blurRadius: 16,
              ),
            ],
          ),
          child: Column(
            spacing: 8.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child:
                        note.hasTitle
                            ? CustomTextWidget(
                              text: note.title!,
                              type: CustomTextType.title,
                            )
                            : CustomTextWidget(text: note.description),
                  ),
                  PriorityBadge(priority: note.priority),
                ],
              ),
              if (note.hasTitle)
                CustomTextWidget(
                  text: note.description,
                  opacity: 0.7,
                  maxLines: 2,
                ),
              CustomTextWidget(
                text: note.dateTime.formatted,
                type: CustomTextType.label,
                opacity: 0.3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
