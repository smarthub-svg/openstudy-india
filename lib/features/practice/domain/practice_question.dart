class PracticeOption {
  const PracticeOption({required this.id, required this.text});

  final String id;
  final Map<String, String> text;

  factory PracticeOption.fromJson(Map<String, dynamic> json) {
    return PracticeOption(
      id: json['id'] as String,
      text: Map<String, String>.from(json['text'] as Map<String, dynamic>),
    );
  }
}

class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctOptionIds,
    required this.explanation,
  });

  final String id;
  final Map<String, String> prompt;
  final List<PracticeOption> options;
  final Set<String> correctOptionIds;
  final Map<String, String> explanation;

  factory PracticeQuestion.fromJson(Map<String, dynamic> json) {
    return PracticeQuestion(
      id: json['id'] as String,
      prompt: Map<String, String>.from(json['prompt'] as Map<String, dynamic>),
      options: (json['options'] as List<dynamic>)
          .map(
            (option) => PracticeOption.fromJson(
              option as Map<String, dynamic>,
            ),
          )
          .toList(growable: false),
      correctOptionIds: (json['correct_option_ids'] as List<dynamic>)
          .cast<String>()
          .toSet(),
      explanation: Map<String, String>.from(
        json['explanation'] as Map<String, dynamic>,
      ),
    );
  }

  bool isCorrect(String selectedOptionId) => correctOptionIds.length == 1 &&
      correctOptionIds.contains(selectedOptionId);
}
