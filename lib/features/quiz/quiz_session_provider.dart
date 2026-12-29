import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/utils/result_calculator.dart';
import '../../data/models/quiz.dart';
import '../history/history_provider.dart';

class QuizSessionState {
  const QuizSessionState({
    required this.quiz,
    required this.answers,
    required this.currentIndex,
    required this.flagged,
    required this.remainingSeconds,
    this.attemptId,
  });

  final Quiz quiz;
  final List<int?> answers;
  final int currentIndex;
  final Set<int> flagged;
  final int remainingSeconds;

  /// Set once the quiz is submitted (manually or by the timer).
  final String? attemptId;

  bool get isSubmitted => attemptId != null;
  int get total => quiz.questions.length;
  int get answeredCount => answers.where((a) => a != null).length;
  bool get isLast => currentIndex == total - 1;
  double get progress => (currentIndex + 1) / total;

  QuizSessionState copyWith({
    List<int?>? answers,
    int? currentIndex,
    Set<int>? flagged,
    int? remainingSeconds,
    String? attemptId,
  }) =>
      QuizSessionState(
        quiz: quiz,
        answers: answers ?? this.answers,
        currentIndex: currentIndex ?? this.currentIndex,
        flagged: flagged ?? this.flagged,
        remainingSeconds: remainingSeconds ?? this.remainingSeconds,
        attemptId: attemptId ?? this.attemptId,
      );
}

/// Owns one quiz attempt: answers, navigation and the countdown.
/// The countdown is derived from a wall-clock deadline (not tick counting), so
/// it stays correct if the app is backgrounded; if the deadline passes while
/// away, the quiz is auto-submitted on the next tick.
class QuizSessionNotifier extends Notifier<QuizSessionState> {
  QuizSessionNotifier(this.quiz);
  final Quiz quiz;

  Timer? _timer;
  late DateTime _deadline;
  late DateTime _startedAt;

  @override
  QuizSessionState build() {
    final now = ref.read(nowProvider)();
    _startedAt = now;
    _deadline = now.add(Duration(seconds: quiz.durationSeconds));
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => _tick());
    ref.onDispose(() => _timer?.cancel());
    return QuizSessionState(
      quiz: quiz,
      answers: List<int?>.filled(quiz.questions.length, null),
      currentIndex: 0,
      flagged: const {},
      remainingSeconds: quiz.durationSeconds,
    );
  }

  int _remaining() {
    final ms = _deadline.difference(ref.read(nowProvider)()).inMilliseconds;
    return ms <= 0 ? 0 : (ms / 1000).ceil();
  }

  void _tick() {
    if (state.isSubmitted) return;
    final r = _remaining();
    if (r != state.remainingSeconds) state = state.copyWith(remainingSeconds: r);
    if (r <= 0) submit(); // auto-submit
  }

  void select(int optionIndex) {
    if (state.isSubmitted) return;
    final a = [...state.answers];
    // Tapping the selected option again clears it.
    a[state.currentIndex] = a[state.currentIndex] == optionIndex ? null : optionIndex;
    state = state.copyWith(answers: a);
  }

  void goTo(int index) {
    if (state.isSubmitted || index < 0 || index >= state.total) return;
    state = state.copyWith(currentIndex: index);
  }

  void next() => goTo(state.currentIndex + 1);
  void previous() => goTo(state.currentIndex - 1);

  void toggleFlag() {
    final f = {...state.flagged};
    if (!f.remove(state.currentIndex)) f.add(state.currentIndex);
    state = state.copyWith(flagged: f);
  }

  /// Scores the quiz, saves it to history and marks the session as finished.
  /// Idempotent: a timer tick racing a manual tap cannot save twice.
  Future<void> submit() async {
    if (state.isSubmitted) return;
    _timer?.cancel();
    final now = ref.read(nowProvider)();
    final elapsed = now.difference(_startedAt).inSeconds;
    final attempt = ResultCalculator.build(
      quiz: quiz,
      answers: state.answers,
      timeTakenSeconds: elapsed,
      now: now,
    );
    // Mark submitted synchronously, before awaiting storage.
    // Order matters: put the attempt into history state *before* announcing
    // it. Navigation to /result/:id is triggered by the state change below and
    // the Result page must always find its attempt (no "not found" / empty
    // screen). `add` updates in-memory state synchronously, then persists.
    final saved = ref.read(historyProvider.notifier).add(attempt);
    state = state.copyWith(attemptId: attempt.id, remainingSeconds: _remaining());
    await saved;
  }
}

final quizSessionProvider = NotifierProvider.autoDispose
    .family<QuizSessionNotifier, QuizSessionState, Quiz>(
        (quiz) => QuizSessionNotifier(quiz));
