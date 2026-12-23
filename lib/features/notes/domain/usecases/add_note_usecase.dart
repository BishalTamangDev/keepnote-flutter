import 'package:dartz/dartz.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';

class AddNoteUseCase {
  const AddNoteUseCase(this._repository);

  final NoteRepository _repository;

  Future<Either<Failure, Unit>> call(NoteEntity note) => _repository.add(note);
}
