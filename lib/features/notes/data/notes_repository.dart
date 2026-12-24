import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/study_note.dart';

final studyNotesProvider = FutureProvider<List<StudyNote>>((ref) async {
  final source = await rootBundle.loadString('content/sample-mathematics.json');
  final pack = jsonDecode(source) as Map<String, dynamic>;
  final notes = pack['notes'] as List<dynamic>;
  return notes
      .map((note) => StudyNote.fromJson(note as Map<String, dynamic>))
      .toList(growable: false);
});
