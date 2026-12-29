import 'localized_text.dart';
import 'question.dart';

class Quiz {
  const Quiz({
    required this.id,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.durationSeconds,
    required this.passPercent,
    required this.questions,
  });

  /// Id of the synthetic "Quick Quiz" built from a random mix of questions.
  static const quickId = 'quick';

  final String id;
  final String icon;
  final LocalizedText title;
  final LocalizedText subtitle;
  final int durationSeconds;
  final int passPercent;
  final List<Question> questions;

  bool get isQuick => id == quickId;

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        id: json['id'] as String,
        icon: json['icon'] as String,
        title: LocalizedText.fromJson(json['title']),
        subtitle: LocalizedText.fromJson(json['subtitle']),
        durationSeconds: json['durationSeconds'] as int,
        passPercent: json['passPercent'] as int,
        questions: (json['questions'] as List)
            .map((q) => Question.fromJson(q as Map<String, dynamic>))
            .toList(),
      );

  Quiz copyWith({List<Question>? questions}) => Quiz(
        id: id,
        icon: icon,
        title: title,
        subtitle: subtitle,
        durationSeconds: durationSeconds,
        passPercent: passPercent,
        questions: questions ?? this.questions,
      );
}
