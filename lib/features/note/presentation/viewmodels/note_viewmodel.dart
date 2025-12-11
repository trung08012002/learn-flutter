import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:learn_flutter_project/features/note/domain/repositories/note_repository.dart';
import 'package:learn_flutter_project/features/note/presentation/viewmodels/note_state.dart';

@injectable
class NoteViewModel extends Notifier<NoteState> {
  final NoteRepository repo;

  NoteViewModel(this.repo);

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
  () => GetIt.instance<NoteViewModel>(),
);
