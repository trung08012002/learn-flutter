import 'package:learn_flutter_project/features/note/domain/entities/note.dart';

abstract class NoteRepository {
  List<Note> getNotes();
}
