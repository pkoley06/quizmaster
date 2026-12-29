import 'dart:math';

import '../datasources/quiz_local_source.dart';
import '../models/localized_text.dart';
import '../models/quiz.dart';

class QuizRepository {
  QuizRepository(this._source);
  final QuizLocalSource _source;

  Future<List<Quiz>> getQuizzes() async =>
      (await _source.readQuizzes()).map(Quiz.fromJson).toList();

  /// "Quick Quiz": [count] random questions drawn from every category.
  Quiz buildQuickQuiz(List<Quiz> quizzes, {int count = 5, Random? random}) {
    final pool = quizzes.expand((q) => q.questions).toList()
      ..shuffle(random ?? Random());
    return Quiz(
      id: Quiz.quickId,
      icon: 'bolt',
      title: const LocalizedText(
          {'en': 'Quick Quiz', 'hi': 'क्विक क्विज़', 'bn': 'কুইক কুইজ'}),
      subtitle: const LocalizedText({
        'en': 'A random mix of questions',
        'hi': 'प्रश्नों का यादृच्छिक मिश्रण',
        'bn': 'প্রশ্নের এলোমেলো মিশ্রণ'
      }),
      durationSeconds: 60,
      passPercent: 40,
      questions: pool.take(count).toList(),
    );
  }
}
