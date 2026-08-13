import 'package:flutter/material.dart';

class EmptyNotes extends StatelessWidget {
  const EmptyNotes({super.key, required this.onCreateNote});
  final VoidCallback onCreateNote;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: const BoxDecoration(
              color: Color(0xFFE2ECE7),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.edit_note_rounded,
              size: 40,
              color: Color(0xFF245F5A),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Nothing written yet.',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF292B29),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Capture a thought, idea, or reminder\nto start your first note.',
            textAlign: TextAlign.center,
            style: TextStyle(height: 1.5, color: Color(0xFF746D63)),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: onCreateNote,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Create Note'),
          ),
        ],
      ),
    ),
  );
}
