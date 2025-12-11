import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:learn_flutter_project/features/note/domain/entities/note.dart'
    show Note;

class NoteItem extends StatelessWidget {
  final Note note;

  const NoteItem({super.key, required this.note});

  String get formattedCreatedAt {
    final jst = note.createdAt.add(const Duration(hours: 9));
    return DateFormat('yyyy年MM月dd日 HH:mm').format(jst);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: title + date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  note.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                formattedCreatedAt,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Content
          Text(note.content, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
