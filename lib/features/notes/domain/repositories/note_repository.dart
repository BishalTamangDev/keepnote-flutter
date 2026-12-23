import 'package:dartz/dartz.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';

abstract interface class NoteRepository {
  /// Returns every note, newest first.
  Future<Either<Failure, List<NoteEntity>>> fetchAll();

  Future<Either<Failure, NoteEntity>> fetch(int id);

  Future<Either<Failure, Unit>> add(NoteEntity note);

  Future<Either<Failure, Unit>> update(NoteEntity note);

  Future<Either<Failure, Unit>> setCompleted(int id, {required bool completed});

  Future<Either<Failure, Unit>> delete(int id);
}
