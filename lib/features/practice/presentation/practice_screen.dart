import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../domain/practice_question.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final Future<List<PracticeQuestion>> _questions = _loadQuestions();
  int _index = 0;
  String? _selectedOptionId;
  bool _submitted = false;

  Future<List<PracticeQuestion>> _loadQuestions() async {
    final source = await rootBundle.loadString(
      'content/sample-mathematics.json',
    );
    final pack = jsonDecode(source) as Map<String, dynamic>;
    return (pack['questions'] as List<dynamic>)
        .map(
          (question) => PracticeQuestion.fromJson(
            question as Map<String, dynamic>,
          ),
        )
        .toList(growable: false);
  }

  void _submit(AppLocalizations l10n) {
    if (_selectedOptionId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.selectAnswer)),
      );
      return;
    }
    setState(() => _submitted = true);
  }

  void _next(int questionCount) {
    setState(() {
      _index = (_index + 1) % questionCount;
      _selectedOptionId = null;
      _submitted = false;
    });
  }

  String _localized(Map<String, String> values, String languageCode) {
    return values[languageCode] ?? values['en'] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.practiceTitle)),
      body: FutureBuilder<List<PracticeQuestion>>(
        future: _questions,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(l10n.loadError));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final questions = snapshot.data!;
          if (questions.isEmpty) {
            return Center(child: Text(l10n.earlyStage));
          }
          final question = questions[_index];
          final isCorrect =
              _submitted && question.isCorrect(_selectedOptionId!);
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                l10n.practiceIntro,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.questionProgress(_index + 1, questions.length),
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Text(
                _localized(question.prompt, languageCode),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 18),
              for (final option in question.options)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Semantics(
                    button: !_submitted,
                    selected: _selectedOptionId == option.id,
                    label: _localized(option.text, languageCode),
                    child: Card(
                      color: _optionColor(context, question, option.id),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: _submitted
                            ? null
                            : () => setState(
                                  () => _selectedOptionId = option.id,
                                ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Icon(_optionIcon(question, option.id)),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _localized(option.text, languageCode),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (_submitted) ...[
                Card(
                  color: isCorrect
                      ? Theme.of(context).colorScheme.tertiaryContainer
                      : Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(isCorrect ? l10n.correct : l10n.tryAgain),
                        const SizedBox(height: 8),
                        Text(
                          '${l10n.explanation}: '
                          '${_localized(question.explanation, languageCode)}',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => _next(questions.length),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(l10n.nextQuestion),
                ),
              ] else ...[
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () => _submit(l10n),
                  child: Text(l10n.submitAnswer),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Color? _optionColor(
    BuildContext context,
    PracticeQuestion question,
    String optionId,
  ) {
    final colors = Theme.of(context).colorScheme;
    if (!_submitted) {
      return _selectedOptionId == optionId ? colors.secondaryContainer : null;
    }
    if (question.correctOptionIds.contains(optionId)) {
      return colors.tertiaryContainer;
    }
    if (_selectedOptionId == optionId) return colors.errorContainer;
    return null;
  }

  IconData _optionIcon(PracticeQuestion question, String optionId) {
    if (!_submitted) {
      return _selectedOptionId == optionId
          ? Icons.radio_button_checked
          : Icons.radio_button_unchecked;
    }
    if (question.correctOptionIds.contains(optionId)) {
      return Icons.check_circle_outline;
    }
    if (_selectedOptionId == optionId) return Icons.cancel_outlined;
    return Icons.radio_button_unchecked;
  }
}
