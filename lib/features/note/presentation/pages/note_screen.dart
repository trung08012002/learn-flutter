import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_flutter_project/features/note/presentation/viewmodels/note_viewmodel.dart';
import 'package:learn_flutter_project/features/note/presentation/widgets/create_note_dialog.dart';
import 'package:learn_flutter_project/features/note/presentation/widgets/note_item.dart';

class NoteScreen extends ConsumerStatefulWidget {
  const NoteScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NoteScreenState();
}

class _NoteScreenState extends ConsumerState<NoteScreen> {
  void popupAddItemDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CreateNoteDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final noteViewModel = ref.watch(noteViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Notes")),
      body: Stack(
        children: [
          ListView.separated(
            itemCount: noteViewModel.notes.length,
            itemBuilder: (context, index) =>
                NoteItem(note: noteViewModel.notes[index]),
            separatorBuilder: (context, index) => const SizedBox(height: 12),
          ),
          Positioned(
            bottom: 32,
            right: 16,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                padding: EdgeInsets.all(16),
                color: Colors.white,
                onPressed: popupAddItemDialog,
                icon: const Icon(Icons.add),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
