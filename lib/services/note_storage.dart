import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/note.dart';

class NoteStorage {
  static const key = 'pocket_notes';
  Future<List<Note>> loadNotes() async {
    try {
      final value = (await SharedPreferences.getInstance()).getString(key);
      if (value == null) return [];
      final decoded = jsonDecode(value);
      if (decoded is! List) return [];
      return decoded.map((item) {
        if (item is! Map) throw const FormatException('Invalid note list.');
        return Note.fromJson(Map<String, Object?>.from(item));
      }).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveNotes(List<Note> notes) async {
    final value = jsonEncode(notes.map((note) => note.toJson()).toList());
    await (await SharedPreferences.getInstance()).setString(key, value);
  }
}
