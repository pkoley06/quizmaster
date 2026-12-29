import 'localized_text.dart';

class Question {
  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final LocalizedText text;
  final List<LocalizedText> options;
  final int correctIndex;
  final LocalizedText explanation;

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json['id'] as String,
        text: LocalizedText.fromJson(json['text']),
        options: (json['options'] as List).map(LocalizedText.fromJson).toList(),
        correctIndex: json['correctIndex'] as int,
        explanation: LocalizedText.fromJson(json['explanation']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text.toJson(),
        'options': options.map((o) => o.toJson()).toList(),
        'correctIndex': correctIndex,
        'explanation': explanation.toJson(),
      };
}
