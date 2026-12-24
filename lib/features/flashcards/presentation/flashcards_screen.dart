import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../notes/data/notes_repository.dart';
import '../../notes/domain/study_note.dart';

class FlashcardsScreen extends ConsumerWidget {
  const FlashcardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;
    final notes = ref.watch(studyNotesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.flashcards)),
      body: notes.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text(l10n.loadError)),
        data: (items) => _FlashcardStudy(
          notes: items,
          languageCode: languageCode,
        ),
      ),
    );
  }
}

class _FlashcardStudy extends StatefulWidget {
  const _FlashcardStudy({required this.notes, required this.languageCode});

  final List<StudyNote> notes;
  final String languageCode;

  @override
  State<_FlashcardStudy> createState() => _FlashcardStudyState();
}

class _FlashcardStudyState extends State<_FlashcardStudy> {
  int _index = 0;
  bool _showAnswer = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (widget.notes.isEmpty) {
      return Center(child: Text(l10n.earlyStage));
    }
    final note = widget.notes[_index];
    final front = note.flashcardFront[widget.languageCode] ??
        note.flashcardFront['en'] ??
        '';
    final back = note.body[widget.languageCode] ?? note.body['en'] ?? '';
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(l10n.flashcardsIntro),
        const SizedBox(height: 16),
        Text(
          '${_index + 1} / ${widget.notes.length}',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 240),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _showAnswer ? back : front,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (!_showAnswer)
          FilledButton(
            onPressed: () => setState(() => _showAnswer = true),
            child: Text(l10n.showAnswer),
          )
        else
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              _ratingButton(l10n.again),
              _ratingButton(l10n.hard),
              _ratingButton(l10n.good),
              _ratingButton(l10n.easy),
            ],
          ),
      ],
    );
  }

  Widget _ratingButton(String label) {
    return OutlinedButton(
      onPressed: () => setState(() {
        _index = (_index + 1) % widget.notes.length;
        _showAnswer = false;
      }),
      child: Text(label),
    );
  }
}
