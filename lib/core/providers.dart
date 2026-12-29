import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/datasources/quiz_local_source.dart';
import '../data/models/quiz.dart';
import '../data/repositories/history_repository.dart';
import '../data/repositories/quiz_repository.dart';
import '../data/repositories/settings_repository.dart';

/// Overridden in main() once SharedPreferences has been loaded.
final sharedPreferencesProvider = Provider<SharedPreferences>(
    (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'));

final quizLocalSourceProvider = Provider((ref) => QuizLocalSource());
final quizRepositoryProvider =
    Provider((ref) => QuizRepository(ref.watch(quizLocalSourceProvider)));
final historyRepositoryProvider =
    Provider((ref) => HistoryRepository(ref.watch(sharedPreferencesProvider)));
final settingsRepositoryProvider =
    Provider((ref) => SettingsRepository(ref.watch(sharedPreferencesProvider)));

/// Wall-clock source; overridable in tests.
final nowProvider = Provider<DateTime Function()>((ref) => DateTime.now);

final quizzesProvider = FutureProvider<List<Quiz>>(
    (ref) => ref.watch(quizRepositoryProvider).getQuizzes());

/// Resolves a quiz id to a playable [Quiz]. "quick" yields a fresh random mix
/// each time, so Retake gives new questions.
Future<Quiz> resolveQuiz(WidgetRef ref, String id) async {
  final quizzes = await ref.read(quizzesProvider.future);
  if (id == Quiz.quickId) {
    return ref.read(quizRepositoryProvider).buildQuickQuiz(quizzes);
  }
  return quizzes.firstWhere((q) => q.id == id).copyWith(); // fresh instance = fresh session
}
