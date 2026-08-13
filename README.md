# Pocket Notes

## Overview

A beginner Flutter and Dart mini project for practicing mobile UI, local state, navigation, form handling, model serialization, persistence, and automated testing.

## Features

- Notes list with latest-updated sorting
- Add, edit, and delete notes
- Delete confirmation
- Empty state
- Shared Preferences local persistence
- Title and content validation
- Responsive pocket-notebook UI
- Unit and widget tests

## Tech Stack

- Flutter
- Dart
- Material 3
- `shared_preferences`
- `flutter_test`

## Flutter Concepts Practiced

`StatelessWidget`, `StatefulWidget`, `setState`, `Navigator`, `Form`, `TextEditingController`, `ListView`, `Future`, async/await, conditional rendering, reusable widgets, and Material 3.

## Dart Concepts Practiced

Classes, constructors, named parameters, null safety, JSON serialization, factory constructors, `copyWith`, `DateTime`, typed collections, and asynchronous `Future` methods.

## Project Structure

```text
lib/
├── models/    Note data model
├── screens/   Notes list and editor
├── services/  Shared Preferences persistence
├── utils/     Timestamp formatting
├── widgets/   NoteTile and EmptyNotes
├── app.dart
└── main.dart
test/          Model and widget tests
android/       Android application project
```

## Note Data Model

Each note contains `id`, `title`, `content`, `createdAt`, and `updatedAt`.

## Local Storage

Notes are JSON-encoded into one string and saved with `shared_preferences` under the key `pocket_notes`. Missing or corrupted data safely falls back to an empty list.

## Validation

- Title: required after trimming, maximum 100 characters
- Content: required after trimming, maximum 2000 characters

## Testing

```bash
flutter test
```

## Getting Started

Requirements: Flutter SDK, Android SDK, and an Android emulator or physical device.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Build

```bash
flutter build apk --debug
```

## Screenshots

### Notes List

![Notes List](./screenshots/notes-list.png)

### Note Editor

![Note Editor](./screenshots/note-editor.png)

### Empty State

![Empty State](./screenshots/empty-state.png)

## Project Scope

This project intentionally excludes a backend, Firebase, complex databases, cloud sync, state-management libraries, search, categories, tags, reminders, and rich text to keep the focus on Flutter fundamentals.
