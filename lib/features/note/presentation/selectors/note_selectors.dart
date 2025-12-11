import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_flutter_project/features/note/domain/entities/note.dart'
    show Note;
import 'package:learn_flutter_project/features/note/presentation/viewmodels/note_viewmodel.dart'
    show noteViewModelProvider;

final notesSelector = Provider<List<Note>>((ref) {
  return ref.watch(noteViewModelProvider.select((s) => s.notes));
});

final loadingSelector = Provider<bool>((ref) {
  return ref.watch(noteViewModelProvider.select((s) => s.loading));
});

final savingSelector = Provider<bool>((ref) {
  return ref.watch(noteViewModelProvider.select((s) => s.saving));
});
