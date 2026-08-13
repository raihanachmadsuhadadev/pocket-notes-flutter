import 'package:flutter/material.dart';

import 'screens/notes_page.dart';

class PocketNotesApp extends StatelessWidget {
  const PocketNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF245F5A);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pocket Notes',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F0E5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          primary: teal,
          surface: const Color(0xFFFFFBF2),
          error: const Color(0xFFA34F48),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Color(0xFF292B29),
            fontWeight: FontWeight.w800,
            letterSpacing: -1.2,
          ),
          bodyMedium: TextStyle(color: Color(0xFF5F5A52), height: 1.45),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFFFFBF2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFD8CEC0)),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),
      home: const NotesPage(),
    );
  }
}
