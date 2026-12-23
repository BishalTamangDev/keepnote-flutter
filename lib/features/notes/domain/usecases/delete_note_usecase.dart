import 'package:dartz/dartz.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';

class DeleteNoteUseCase {
  const DeleteNoteUseCase(this._repository);

  final NoteRepository _repository;

  Future<Either<Failure, Unit>> call(int id) => _repository.delete(id);
}
