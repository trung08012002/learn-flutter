import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_flutter_project/core/di/injector.dart';
import 'package:learn_flutter_project/features/note/domain/repositories/note_repository.dart';
import 'package:learn_flutter_project/features/note/presentation/viewmodels/note_state.dart';

class NoteViewModel extends Notifier<NoteState> {
  final NoteRepository repo = getIt<NoteRepository>();

  @override
  NoteState build() {
    return NoteState(notes: repo.getNotes());
  }

  Future<void> loadNotes() async {
    state = state.copyWith(loading: true);

    try {
      final data = repo.getNotes();
      state = state.copyWith(loading: false, notes: data);
    } catch (e) {
      state = state.copyWith(loading: false);
      rethrow;
    }
  }
}

final noteViewModelProvider = NotifierProvider<NoteViewModel, NoteState>(
  () => NoteViewModel(),
);
