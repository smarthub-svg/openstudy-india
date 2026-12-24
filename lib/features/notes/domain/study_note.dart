class StudyNote {
  const StudyNote({
    required this.id,
    required this.title,
    required this.body,
    required this.flashcardFront,
  });

  final String id;
  final Map<String, String> title;
  final Map<String, String> body;
  final Map<String, String> flashcardFront;

  factory StudyNote.fromJson(Map<String, dynamic> json) {
    return StudyNote(
      id: json['id'] as String,
      title: Map<String, String>.from(json['title'] as Map<String, dynamic>),
      body: Map<String, String>.from(json['body'] as Map<String, dynamic>),
      flashcardFront: Map<String, String>.from(
        json['flashcard_front'] as Map<String, dynamic>,
      ),
    );
  }
}
