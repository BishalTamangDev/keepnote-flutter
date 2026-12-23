import 'package:dartz/dartz.dart' show Either, Left, Right, Unit, unit;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepnote/app.dart';
import 'package:keepnote/config/routes/app_router.dart';
import 'package:keepnote/core/error/failures.dart';
import 'package:keepnote/features/notes/domain/entities/note_entity.dart';
import 'package:keepnote/features/notes/domain/repositories/note_repository.dart';

void main() {
  late FakeNoteRepository repository;

  setUp(() {
    repository = FakeNoteRepository();
    AppRouter.router.go(AppRoutes.home);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(KeepNote(noteRepository: repository));
    await tester.pumpAndSettle();
  }

  Future<void> seedAndOpenNote(WidgetTester tester) async {
    await repository.add(
      NoteEntity(
        title: 'Groceries',
        description: 'Milk',
        dateTime: DateTime(2025),
      ),
    );
    await pumpApp(tester);
    await tester.tap(find.text('Groceries'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the empty message without notes', (tester) async {
    await pumpApp(tester);

    expect(find.text("Note hasn't been added yet!"), findsOneWidget);
  });

  testWidgets('shows an error when notes cannot be loaded', (tester) async {
    repository.failing = true;
    await pumpApp(tester);

    expect(find.text('An error occurred!'), findsOneWidget);
  });

  testWidgets('requires a description', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Description must be provided.'), findsOneWidget);
    expect(repository.notes, isEmpty);
  });

  testWidgets('adds a note and lists it', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Groceries');
    await tester.enterText(find.byType(TextField).last, 'Milk');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Note added successfully.'), findsOneWidget);
    expect(find.text('Groceries'), findsNothing); // the form was cleared

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(find.text('Groceries'), findsOneWidget);
  });

  testWidgets('updates a note and refreshes its details', (tester) async {
    await seedAndOpenNote(tester);
    await tester.tap(find.byIcon(Icons.edit));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Bread');
    await tester.tap(find.text('Update'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(find.text('Note Details'), findsOneWidget);
    expect(find.text('Bread'), findsOneWidget);
  });

  testWidgets('toggles completion', (tester) async {
    await seedAndOpenNote(tester);
    await tester.tap(find.text('Mark as Completed'));
    await tester.pumpAndSettle();

    expect(find.text('Mark as Pending'), findsOneWidget);
    expect(repository.notes.values.single.completed, isTrue);
  });

  testWidgets('keeps the status when toggling fails', (tester) async {
    await seedAndOpenNote(tester);
    repository.failing = true;
    await tester.tap(find.text('Mark as Completed'));
    await tester.pumpAndSettle();

    expect(find.text('An error occurred!'), findsOneWidget);
    expect(find.text('Mark as Completed'), findsOneWidget);
  });

  testWidgets('deletes a note after confirmation', (tester) async {
    await seedAndOpenNote(tester);
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes, Delete'));
    await tester.pumpAndSettle();

    expect(repository.notes, isEmpty);
    expect(find.text("Note hasn't been added yet!"), findsOneWidget);
  });

  testWidgets('shows not found for an invalid note id', (tester) async {
    await pumpApp(tester);
    AppRouter.router.go('/note/view/abc');
    await tester.pumpAndSettle();

    expect(find.text('Page Not Found!'), findsOneWidget);
  });
}

class FakeNoteRepository implements NoteRepository {
  final Map<int, NoteEntity> notes = {};
  bool failing = false;
  int _nextId = 1;

  Either<Failure, T> _result<T>(T Function() action) =>
      failing
          ? const Left(LocalDatabaseFailure('Database unavailable'))
          : Right(action());

  void _save(int id, NoteEntity note) {
    notes[id] = NoteEntity(
      id: id,
      title: note.title,
      description: note.description,
      priority: note.priority,
      completed: note.completed,
      dateTime: note.dateTime,
    );
  }

  @override
  Future<Either<Failure, List<NoteEntity>>> fetchAll() async =>
      _result(() => notes.values.toList().reversed.toList());

  @override
  Future<Either<Failure, NoteEntity>> fetch(int id) async =>
      _result(() => notes[id]!);

  @override
  Future<Either<Failure, Unit>> add(NoteEntity note) async => _result(() {
    _save(_nextId++, note);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> update(NoteEntity note) async => _result(() {
    _save(note.id!, note);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> setCompleted(
    int id, {
    required bool completed,
  }) async => _result(() {
    notes[id] = notes[id]!.copyWith(completed: completed);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> delete(int id) async => _result(() {
    notes.remove(id);
    return unit;
  });
}
