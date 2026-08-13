import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_notes_flutter/models/note.dart';

void main() {
  final created = DateTime.utc(2026, 8, 14, 2, 30);
  final updated = DateTime.utc(2026, 8, 14, 3);
  final note = Note(
    id: '1',
    title: 'Idea',
    content: 'Build it',
    createdAt: created,
    updatedAt: updated,
  );
  test('toJson serializes all fields', () {
    expect(note.toJson(), {
      'id': '1',
      'title': 'Idea',
      'content': 'Build it',
      'createdAt': created.toIso8601String(),
      'updatedAt': updated.toIso8601String(),
    });
  });
  test('fromJson recreates the model', () {
    final result = Note.fromJson(note.toJson());
    expect(result.id, note.id);
    expect(result.title, note.title);
    expect(result.content, note.content);
    expect(result.createdAt, note.createdAt);
    expect(result.updatedAt, note.updatedAt);
  });
  test('copyWith changes selected fields', () {
    final result = note.copyWith(title: 'Changed');
    expect(result.title, 'Changed');
  });
  test('copyWith preserves unchanged fields', () {
    final result = note.copyWith(content: 'New');
    expect(result.id, note.id);
    expect(result.title, note.title);
    expect(result.createdAt, note.createdAt);
  });
}
