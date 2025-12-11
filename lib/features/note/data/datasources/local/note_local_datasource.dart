import 'package:injectable/injectable.dart';
import 'package:learn_flutter_project/features/note/data/models/note_model.dart';

@lazySingleton
class NoteLocalDatasource {
  List<NoteModel> getNotes() {
    return List.of([
      NoteModel(
        id: 1,
        title: "s",
        content: "content",
        createdAt: DateTime.now(),
      ),
      NoteModel(
        id: 2,
        title: "s",
        content: "content",
        createdAt: DateTime.now(),
      ),
      NoteModel(
        id: 3,
        title: "s",
        content: "content",
        createdAt: DateTime.now(),
      ),
    ]);
  }
}
