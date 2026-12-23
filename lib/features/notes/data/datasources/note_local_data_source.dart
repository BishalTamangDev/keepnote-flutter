import 'package:keepnote/features/notes/data/models/note_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// SQLite access for notes. Errors are thrown and handled by the repository.
class NoteLocalDataSource {
  static const String _databaseName = 'note.db';
  static const int _databaseVersion = 1;
  static const String _tableName = 'note_tbl';

  Database? _database;

  Future<Database> _getDatabase() async => _database ??= await _openDatabase();

  Future<Database> _openDatabase() async {
    return openDatabase(
      join(await getDatabasesPath(), _databaseName),
      version: _databaseVersion,
      onCreate:
          (db, version) => db.execute('''
            CREATE TABLE IF NOT EXISTS $_tableName (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT,
              description TEXT,
              priority TEXT,
              completed INTEGER,
              date_time TEXT
            )
          '''),
    );
  }

  /// Returns every note, newest first.
  Future<List<NoteModel>> fetchAll() async {
    final db = await _getDatabase();
    final rows = await db.query(_tableName, orderBy: 'id DESC');
    return rows.map(NoteModel.fromMap).toList();
  }

  /// Returns the note with [id], or `null` if it does not exist.
  Future<NoteModel?> fetch(int id) async {
    final db = await _getDatabase();
    final rows = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : NoteModel.fromMap(rows.first);
  }

  Future<void> insert(NoteModel note) async {
    final db = await _getDatabase();
    await db.insert(_tableName, note.toMap());
  }

  /// Returns the number of updated rows.
  Future<int> update(NoteModel note) => _updateRow(note.id, note.toMap());

  /// Returns the number of updated rows.
  Future<int> setCompleted(int id, {required bool completed}) =>
      _updateRow(id, {'completed': completed ? 1 : 0});

  /// Returns the number of deleted rows.
  Future<int> delete(int id) async {
    final db = await _getDatabase();
    return db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> _updateRow(int? id, Map<String, Object?> values) async {
    final db = await _getDatabase();
    return db.update(_tableName, values, where: 'id = ?', whereArgs: [id]);
  }
}
