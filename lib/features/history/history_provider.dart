import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../data/models/quiz_attempt.dart';

class HistoryNotifier extends Notifier<List<QuizAttempt>> {
  @override
  List<QuizAttempt> build() => ref.read(historyRepositoryProvider).load();

  /// Updates in-memory state first so the Result screen can read the attempt
  /// immediately, then persists.
  Future<void> add(QuizAttempt a) async {
    state = [a, ...state];
    await ref.read(historyRepositoryProvider).add(a);
  }

  Future<void> delete(String id) async =>
      state = await ref.read(historyRepositoryProvider).delete(id);

  Future<void> clear() async {
    await ref.read(historyRepositoryProvider).clear();
    state = [];
  }
}

final historyProvider =
    NotifierProvider<HistoryNotifier, List<QuizAttempt>>(HistoryNotifier.new);

final attemptByIdProvider = Provider.family<QuizAttempt?, String>((ref, id) {
  for (final a in ref.watch(historyProvider)) {
    if (a.id == id) return a;
  }
  return null;
});
