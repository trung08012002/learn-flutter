import 'package:injectable/injectable.dart';
import 'package:learn_flutter_project/features/note/data/datasources/local/note_local_datasource.dart';
import 'package:learn_flutter_project/features/note/domain/entities/note.dart';
import 'package:learn_flutter_project/features/note/domain/repositories/note_repository.dart';

@LazySingleton(as: NoteRepository)
class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDatasource local;

  NoteRepositoryImpl(this.local);
  @override
  List<Note> getNotes() {
    return local.getNotes();
  }
}
