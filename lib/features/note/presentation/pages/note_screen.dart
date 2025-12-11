import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_flutter_project/features/note/presentation/viewmodels/note_viewmodel.dart';

class NoteScreen extends ConsumerStatefulWidget {
  const NoteScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NoteScreenState();
}

class _NoteScreenState extends ConsumerState<NoteScreen> {
  @override
  Widget build(BuildContext context) {
    final notes = ref.watch(noteViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Notes")),
      body: ListView(
        children: notes.notes
            .map((e) => ListTile(title: Text(e.title)))
            .toList(),
      ),
    );
  }
}
