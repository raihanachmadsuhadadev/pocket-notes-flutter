import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_storage.dart';
import '../widgets/empty_notes.dart';
import '../widgets/note_tile.dart';
import 'note_editor_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key, this.storage});
  final NoteStorage? storage;
  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  late final NoteStorage _storage;
  List<Note> _notes = [];
  bool _isLoading = true;
  @override
  void initState() {
    super.initState();
    _storage = widget.storage ?? NoteStorage();
    _load();
  }

  Future<void> _load() async {
    final notes = await _storage.loadNotes();
    notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    if (mounted) {
      setState(() {
        _notes = notes;
        _isLoading = false;
      });
    }
  }

  Future<void> _persist() => _storage.saveNotes(_notes);
  Future<void> _openEditor([Note? existing]) async {
    final result = await Navigator.push<NoteEditorResult>(
      context,
      MaterialPageRoute(builder: (_) => NoteEditorPage(note: existing)),
    );
    if (result == null) return;
    setState(() {
      if (result.deleted && existing != null) {
        _notes.removeWhere((note) => note.id == existing.id);
      } else if (result.note != null) {
        final index = _notes.indexWhere((note) => note.id == result.note!.id);
        if (index < 0) {
          _notes.add(result.note!);
        } else {
          _notes[index] = result.note!;
        }
      }
      _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    });
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    final label = '${_notes.length} ${_notes.length == 1 ? 'NOTE' : 'NOTES'}';
    return Scaffold(
      floatingActionButton: _notes.isEmpty || _isLoading
          ? null
          : FloatingActionButton(
              onPressed: () => _openEditor(),
              tooltip: 'New Note',
              child: const Icon(Icons.add_rounded),
            ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'POCKET NOTES',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.1,
                  color: Color(0xFF245F5A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your thoughts, kept close.',
                style: Theme.of(context).textTheme.headlineLarge
                    ?.copyWith(fontSize: 30),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                      color: Color(0xFF746D63),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(child: Divider(color: Color(0xFFD4C9BA))),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _notes.isEmpty
                    ? EmptyNotes(onCreateNote: () => _openEditor())
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 88),
                        itemCount: _notes.length,
                        itemBuilder: (context, index) => NoteTile(
                          note: _notes[index],
                          onTap: () => _openEditor(_notes[index]),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
