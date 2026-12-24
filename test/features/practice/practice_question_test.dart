import 'package:flutter_test/flutter_test.dart';
import 'package:openstudy_india/features/practice/domain/practice_question.dart';

void main() {
  group('PracticeQuestion', () {
    final question = PracticeQuestion.fromJson({
      'id': 'fraction-sum',
      'prompt': {'en': 'What is 1 + 1?', 'hi': '1 + 1 कितना है?'},
      'options': [
        {
          'id': 'two',
          'text': {'en': '2', 'hi': '2'},
        },
        {
          'id': 'three',
          'text': {'en': '3', 'hi': '3'},
        },
      ],
      'correct_option_ids': ['two'],
      'explanation': {
        'en': 'One plus one is two.',
        'hi': 'एक और एक दो होते हैं।',
      },
    });

    test('accepts the correct option', () {
      expect(question.isCorrect('two'), isTrue);
    });

    test('rejects an incorrect option', () {
      expect(question.isCorrect('three'), isFalse);
    });
  });
}
