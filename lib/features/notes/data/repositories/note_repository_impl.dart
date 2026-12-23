import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/data/datasources/note_local_data_source.dart';
import 'package:keepnote/features/notes/data/models/note_model.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  const NoteRepositoryImpl(this._localDataSource);

  static const _notFound = LocalDatabaseFailure('Note not found!');

  final NoteLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<NoteEntity>>> fetchAll() =>
      _guard(() async => Right(await _localDataSource.fetchAll()));

  @override
  Future<Either<Failure, NoteEntity>> fetch(int id) => _guard(() async {
    final note = await _localDataSource.fetch(id);
    return note == null ? const Left(_notFound) : Right(note);
  });

  @override
  Future<Either<Failure, Unit>> add(NoteEntity note) => _guard(() async {
    await _localDataSource.insert(NoteModel.fromEntity(note));
    return const Right(unit);
  });

  @override
  Future<Either<Failure, Unit>> update(NoteEntity note) =>
      _guardWrite(() => _localDataSource.update(NoteModel.fromEntity(note)));

  @override
  Future<Either<Failure, Unit>> setCompleted(
    int id, {
    required bool completed,
  }) => _guardWrite(
    () => _localDataSource.setCompleted(id, completed: completed),
  );

  @override
  Future<Either<Failure, Unit>> delete(int id) =>
      _guardWrite(() => _localDataSource.delete(id));

  /// Fails with [_notFound] when [write] affects no rows.
  Future<Either<Failure, Unit>> _guardWrite(Future<int> Function() write) =>
      _guard(
        () async =>
            await write() > 0 ? const Right(unit) : const Left(_notFound),
      );

  /// Converts anything thrown by [action] into a [LocalDatabaseFailure].
  Future<Either<Failure, T>> _guard<T>(
    Future<Either<Failure, T>> Function() action,
  ) async {
    try {
      return await action();
    } catch (error, stackTrace) {
      debugPrint('Local database error: $error\n$stackTrace');
      return Left(LocalDatabaseFailure(error.toString()));
    }
  }
}
