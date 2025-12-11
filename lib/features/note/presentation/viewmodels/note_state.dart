import '../../domain/entities/note.dart';

class NoteState {
  final bool loading;
  final bool saving;
  final List<Note> notes;

  const NoteState({
    this.loading = false,
    this.saving = false,
    this.notes = const [],
  });

  NoteState copyWith({bool? loading, bool? saving, List<Note>? notes}) {
    return NoteState(
      loading: loading ?? this.loading,
      saving: saving ?? this.saving,
      notes: notes ?? this.notes,
    );
  }
}
