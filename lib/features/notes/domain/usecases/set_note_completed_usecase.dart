import 'package:dartz/dartz.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';

class SetNoteCompletedUseCase {
  const SetNoteCompletedUseCase(this._repository);

  final NoteRepository _repository;

  Future<Either<Failure, Unit>> call(int id, {required bool completed}) =>
      _repository.setCompleted(id, completed: completed);
}
