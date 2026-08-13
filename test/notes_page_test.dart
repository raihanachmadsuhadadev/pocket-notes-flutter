import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_notes_flutter/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const PocketNotesApp());
  await tester.pumpAndSettle();
}

Future<void> openEditor(WidgetTester tester) async {
  await tester.tap(find.text('Create Note'));
  await tester.pumpAndSettle();
}

Future<void> addNote(
  WidgetTester tester, {
  String title = 'Project Ideas',
  String content = 'Build small portfolio apps.',
}) async {
  await openEditor(tester);
  await tester.enterText(find.byKey(const Key('titleField')), title);
  await tester.enterText(find.byKey(const Key('contentField')), content);
  await tester.tap(find.text('Save Note'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  testWidgets('empty state renders when no notes', (tester) async {
    await pumpApp(tester);
    expect(find.text('Nothing written yet.'), findsOneWidget);
    expect(find.text('0 NOTES'), findsOneWidget);
  });
  testWidgets('Create Note opens editor', (tester) async {
    await pumpApp(tester);
    await openEditor(tester);
    expect(find.text('New Note'), findsOneWidget);
  });
  testWidgets('required validation works', (tester) async {
    await pumpApp(tester);
    await openEditor(tester);
    await tester.tap(find.text('Save Note'));
    await tester.pump();
    expect(find.text('Title is required.'), findsOneWidget);
    expect(find.text('Note content is required.'), findsOneWidget);
  });
  testWidgets('valid note can be added and appears in list', (tester) async {
    await pumpApp(tester);
    await addNote(tester);
    expect(find.text('Project Ideas'), findsOneWidget);
    expect(find.text('Build small portfolio apps.'), findsOneWidget);
    expect(find.text('1 NOTE'), findsOneWidget);
  });
  testWidgets('tapping note opens edit and saves changes', (tester) async {
    await pumpApp(tester);
    await addNote(tester);
    await tester.tap(find.text('Project Ideas'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Note'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('titleField')), 'Updated Idea');
    await tester.enterText(
      find.byKey(const Key('contentField')),
      'Updated content',
    );
    await tester.tap(find.text('Save Note'));
    await tester.pumpAndSettle();
    expect(find.text('Updated Idea'), findsOneWidget);
    expect(find.text('Updated content'), findsOneWidget);
  });
  testWidgets('delete confirmation can be cancelled', (tester) async {
    await pumpApp(tester);
    await addNote(tester);
    await tester.tap(find.text('Project Ideas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete Note'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this note?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Note'), findsOneWidget);
  });
  testWidgets('confirmed delete returns to empty state', (tester) async {
    await pumpApp(tester);
    await addNote(tester);
    await tester.tap(find.text('Project Ideas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete Note'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing written yet.'), findsOneWidget);
  });
  testWidgets('saved note persists in shared preferences', (tester) async {
    await pumpApp(tester);
    await addNote(tester);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const PocketNotesApp());
    await tester.pumpAndSettle();
    expect(find.text('Project Ideas'), findsOneWidget);
  });
}
