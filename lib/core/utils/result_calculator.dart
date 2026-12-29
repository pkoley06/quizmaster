import 'package:uuid/uuid.dart';

import '../../data/models/quiz.dart';
import '../../data/models/quiz_attempt.dart';

/// Pure business logic: turns a finished session into a scored attempt.
class ResultCalculator {
  const ResultCalculator._();

  static QuizAttempt build({
    required Quiz quiz,
    required List<int?> answers,
    required int timeTakenSeconds,
    DateTime? now,
  }) {
    assert(answers.length == quiz.questions.length);
    return QuizAttempt(
      id: const Uuid().v4(),
      quizId: quiz.id,
      quizTitle: quiz.title,
      date: now ?? DateTime.now(),
      timeTakenSeconds: timeTakenSeconds.clamp(0, quiz.durationSeconds),
      passPercent: quiz.passPercent,
      questions: quiz.questions,
      answers: List.unmodifiable(answers),
    );
  }

  /// Average percentage across attempts (0 when there are none).
  static int averagePercent(List<QuizAttempt> attempts) => attempts.isEmpty
      ? 0
      : (attempts.map((a) => a.percent).reduce((a, b) => a + b) /
              attempts.length)
          .round();
}
