import 'package:dartz/dartz.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';

class FetchAllNotesUseCase {
  const FetchAllNotesUseCase(this._repository);

  final NoteRepository _repository;

  Future<Either<Failure, List<NoteEntity>>> call() => _repository.fetchAll();
}
