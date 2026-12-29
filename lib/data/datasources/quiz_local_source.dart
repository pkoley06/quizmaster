import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

/// Reads the dummy quiz JSON bundled with the app (no backend).
class QuizLocalSource {
  QuizLocalSource({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const assetPath = 'assets/data/quizzes.json';
  final AssetBundle _bundle;

  Future<List<Map<String, dynamic>>> readQuizzes() async {
    final raw = await _bundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return (decoded['quizzes'] as List).cast<Map<String, dynamic>>();
  }
}
