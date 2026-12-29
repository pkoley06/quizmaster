import 'localized_text.dart';
import 'question.dart';

/// A finished quiz. Stores a snapshot of the questions so review keeps
/// working even if the bundled JSON later changes.
class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.quizId,
    required this.quizTitle,
    required this.date,
    required this.timeTakenSeconds,
    required this.passPercent,
    required this.questions,
    required this.answers,
  });

  final String id;
  final String quizId;
  final LocalizedText quizTitle;
  final DateTime date;
  final int timeTakenSeconds;
  final int passPercent;
  final List<Question> questions;

  /// Selected option index per question; null = skipped.
  final List<int?> answers;

  int get total => questions.length;

  int get correct {
    var c = 0;
    for (var i = 0; i < total; i++) {
      if (answers[i] == questions[i].correctIndex) c++;
    }
    return c;
  }

  int get skipped => answers.where((a) => a == null).length;
  int get wrong => total - correct - skipped;
  int get percent => total == 0 ? 0 : (correct * 100 / total).round();
  bool get passed => percent >= passPercent;

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
        id: json['id'] as String,
        quizId: json['quizId'] as String,
        quizTitle: LocalizedText.fromJson(json['quizTitle']),
        date: DateTime.parse(json['date'] as String),
        timeTakenSeconds: json['timeTakenSeconds'] as int,
        passPercent: json['passPercent'] as int,
        questions: (json['questions'] as List)
            .map((q) => Question.fromJson(q as Map<String, dynamic>))
            .toList(),
        answers: (json['answers'] as List).map((a) => a as int?).toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'quizId': quizId,
        'quizTitle': quizTitle.toJson(),
        'date': date.toIso8601String(),
        'timeTakenSeconds': timeTakenSeconds,
        'passPercent': passPercent,
        'questions': questions.map((q) => q.toJson()).toList(),
        'answers': answers,
      };
}
