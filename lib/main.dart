import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keepnote/app.dart';
import 'package:keepnote/features/notes/data/datasources/note_local_data_source.dart';
import 'package:keepnote/features/notes/data/repositories/note_repository_impl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(KeepNote(noteRepository: NoteRepositoryImpl(NoteLocalDataSource())));
}
