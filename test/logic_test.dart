import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quizmaster/core/providers.dart';
import 'package:quizmaster/core/utils/result_calculator.dart';
import 'package:quizmaster/data/models/localized_text.dart';
import 'package:quizmaster/data/models/question.dart';
import 'package:quizmaster/data/models/quiz.dart';
import 'package:quizmaster/data/models/quiz_attempt.dart';
import 'package:quizmaster/data/repositories/history_repository.dart';
import 'package:quizmaster/data/repositories/settings_repository.dart';
import 'package:quizmaster/features/history/history_provider.dart';
import 'package:quizmaster/features/quiz/quiz_session_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Quiz _quiz({int seconds = 60}) => Quiz(
      id: 't',
      icon: 'code',
      title: const LocalizedText({'en': 'Test'}),
      subtitle: const LocalizedText({'en': 'sub'}),
      durationSeconds: seconds,
      passPercent: 50,
      questions: [
        for (var i = 0; i < 4; i++)
          Question(
            id: 'q$i',
            text: LocalizedText({'en': 'Q$i'}),
            options: const [
              LocalizedText({'en': 'a'}),
              LocalizedText({'en': 'b'}),
            ],
            correctIndex: 0,
            explanation: const LocalizedText({'en': 'e'}),
          ),
      ],
    );

void main() {
  group('ResultCalculator / QuizAttempt', () {
    test('counts correct, wrong, skipped and pass/fail', () {
      final a = ResultCalculator.build(
          quiz: _quiz(), answers: [0, 1, null, 0], timeTakenSeconds: 20);
      expect(a.correct, 2);
      expect(a.wrong, 1);
      expect(a.skipped, 1);
      expect(a.percent, 50);
      expect(a.passed, isTrue); // 50 >= passPercent 50
    });

    test('time taken is clamped to the time limit', () {
      final a = ResultCalculator.build(
          quiz: _quiz(seconds: 30), answers: [null, null, null, null], timeTakenSeconds: 99);
      expect(a.timeTakenSeconds, 30);
      expect(a.percent, 0);
      expect(a.passed, isFalse);
    });

    test('JSON round trip keeps everything', () {
      final a = ResultCalculator.build(
          quiz: _quiz(), answers: [0, null, 1, 0], timeTakenSeconds: 12);
      final b = QuizAttempt.fromJson(a.toJson());
      expect(b.id, a.id);
      expect(b.answers, a.answers);
      expect(b.correct, a.correct);
      expect(b.questions.length, 4);
    });

    test('average percent', () {
      final x = ResultCalculator.build(quiz: _quiz(), answers: [0, 0, 0, 0], timeTakenSeconds: 1);
      final y = ResultCalculator.build(quiz: _quiz(), answers: [1, 1, 1, 1], timeTakenSeconds: 1);
      expect(ResultCalculator.averagePercent([x, y]), 50);
      expect(ResultCalculator.averagePercent([]), 0);
    });

    test('LocalizedText falls back to English', () {
      const t = LocalizedText({'en': 'Hi', 'hi': 'नमस्ते'});
      expect(t.resolve('hi'), 'नमस्ते');
      expect(t.resolve('bn'), 'Hi');
    });
  });

  group('Repositories', () {
    test('history persists, sorts newest first, deletes and clears', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = HistoryRepository(await SharedPreferences.getInstance());
      final old = ResultCalculator.build(
          quiz: _quiz(), answers: [0, 0, 0, 0], timeTakenSeconds: 5, now: DateTime(2026, 1, 1));
      final recent = ResultCalculator.build(
          quiz: _quiz(), answers: [1, 1, 1, 1], timeTakenSeconds: 5, now: DateTime(2026, 6, 1));
      await repo.add(old);
      await repo.add(recent);
      expect(repo.load().map((a) => a.id), [recent.id, old.id]);
      await repo.delete(old.id);
      expect(repo.load().length, 1);
      await repo.clear();
      expect(repo.load(), isEmpty);
    });

    test('corrupt history does not crash', () async {
      SharedPreferences.setMockInitialValues({'quiz_history_v1': '{not json'});
      final repo = HistoryRepository(await SharedPreferences.getInstance());
      expect(repo.load(), isEmpty);
    });

    test('settings persist theme and language', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repo = SettingsRepository(prefs);
      expect(repo.load().themeMode, ThemeMode.system);
      await repo.saveThemeMode(ThemeMode.dark);
      await repo.saveLanguage('bn');
      final s = SettingsRepository(prefs).load();
      expect(s.themeMode, ThemeMode.dark);
      expect(s.locale, const Locale('bn'));
    });
  });

  group('QuizSession', () {
    late ProviderContainer container;
    late DateTime clock;

    Future<void> setup() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      clock = DateTime(2026, 1, 1, 12);
      container = ProviderContainer(overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        nowProvider.overrideWithValue(() => clock),
      ]);
      addTearDown(container.dispose);
    }

    test('select, toggle off, navigate and flag', () async {
      await setup();
      final quiz = _quiz();
      final p = quizSessionProvider(quiz);
      container.listen(p, (_, _) {}); // keep the autoDispose provider alive
      final n = container.read(p.notifier);
      n.select(1);
      expect(container.read(p).answers[0], 1);
      n.select(1);
      expect(container.read(p).answers[0], isNull);
      n.next();
      n.next();
      expect(container.read(p).currentIndex, 2);
      n.goTo(99); // out of range is ignored
      expect(container.read(p).currentIndex, 2);
      n.toggleFlag();
      expect(container.read(p).flagged, {2});
    });

    test('manual submit saves once and is idempotent', () async {
      await setup();
      final quiz = _quiz();
      final p = quizSessionProvider(quiz);
      container.listen(p, (_, _) {});
      final n = container.read(p.notifier);
      n.select(0);
      clock = clock.add(const Duration(seconds: 15));
      await n.submit();
      await n.submit();
      final history = container.read(historyProvider);
      expect(history.length, 1);
      expect(history.first.id, container.read(p).attemptId);
      expect(history.first.correct, 1);
      expect(history.first.skipped, 3);
      expect(history.first.timeTakenSeconds, 15);
    });

    testWidgets('timer counts down and auto-submits at zero', (tester) async {
      await setup();
      final quiz = _quiz(seconds: 5);
      final p = quizSessionProvider(quiz);
      container.listen(p, (_, _) {});
      container.read(p.notifier).select(0);

      clock = clock.add(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 2));
      expect(container.read(p).remainingSeconds, 3);
      expect(container.read(p).isSubmitted, isFalse);

      clock = clock.add(const Duration(seconds: 3));
      await tester.pump(const Duration(seconds: 3));
      expect(container.read(p).isSubmitted, isTrue);
      expect(container.read(historyProvider).length, 1);
      expect(container.read(historyProvider).first.timeTakenSeconds, 5);
    });
  });
}
