import 'dart:io';

import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show AssetBundle, ByteData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:quizmaster/app.dart';
import 'package:quizmaster/core/providers.dart';
import 'package:quizmaster/data/datasources/quiz_local_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FileBundle extends AssetBundle {
  @override
  Future<ByteData> load(String key) => throw UnimplementedError();
  @override
  Future<String> loadString(String key, {bool cache = true}) =>
      SynchronousFuture(File(key).readAsStringSync());
}

late DateTime _clock;

Future<void> _boot(WidgetTester t) async {
  t.view.physicalSize = const Size(800, 1800);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  _clock = DateTime(2026, 1, 1, 12);
  await t.pumpWidget(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      nowProvider.overrideWithValue(() => _clock),
      quizLocalSourceProvider
          .overrideWithValue(QuizLocalSource(bundle: _FileBundle())),
    ],
    child: const QuizMasterApp(),
  ));
  await t.pump(const Duration(seconds: 2));
  await t.pumpAndSettle();
}

/// A real page must always be on screen: never a blank navigator.
void _expectScreen(WidgetTester t, Finder marker) {
  expect(find.byType(Scaffold), findsWidgets, reason: 'blank screen: no Scaffold');
  expect(marker, findsWidgets);
}

Future<void> _back(WidgetTester t) async {
  await t.binding.handlePopRoute();
  await t.pumpAndSettle();
}

Future<void> _startFlutterQuiz(WidgetTester t) async {
  await t.tap(find.text('Flutter & Dart'));
  await t.pumpAndSettle();
}

Future<void> _submitAll(WidgetTester t) async {
  for (var i = 0; i < 4; i++) {
    await t.tap(find.text('Next Question'));
    await t.pumpAndSettle();
  }
  await t.tap(find.text('Submit Quiz'));
  await t.pumpAndSettle();
  await t.tap(find.text('Submit'));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('submit -> system back goes Home, never blank', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await _submitAll(t);
    _expectScreen(t, find.text('Quiz Complete'));

    await _back(t); // result: back -> home
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('result -> review -> back -> back -> home', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await _submitAll(t);
    await t.tap(find.text('Review Answers'));
    await t.pumpAndSettle();
    _expectScreen(t, find.text('Answer Review'));
    await _back(t);
    _expectScreen(t, find.text('Quiz Complete'));
    await _back(t);
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('retake from result then back out of the quiz', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await _submitAll(t);
    await t.tap(find.text('Retake Quiz'));
    await t.pumpAndSettle();
    _expectScreen(t, find.text('Question 1 of 5'));
    await _back(t); // exit dialog
    expect(find.text('Exit Quiz'), findsOneWidget);
    await t.tap(find.text('Confirm'));
    await t.pumpAndSettle();
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('retake, then submit again, then back', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await _submitAll(t);
    await t.tap(find.text('Retake Quiz'));
    await t.pumpAndSettle();
    await _submitAll(t);
    _expectScreen(t, find.text('Quiz Complete'));
    await _back(t);
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('history result -> back -> history tab still there', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await _submitAll(t);
    await t.tap(find.text('Back to Home'));
    await t.pumpAndSettle();
    await t.tap(find.text('History').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Flutter & Dart').first);
    await t.pumpAndSettle();
    _expectScreen(t, find.text('Quiz Complete'));
    await _back(t);
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('timer ends while the exit dialog is open', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await t.tap(find.byIcon(Icons.close_rounded));
    await t.pumpAndSettle();
    expect(find.text('Exit Quiz'), findsOneWidget);

    _clock = _clock.add(const Duration(seconds: 61));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    // The dialog must not be left dangling over a different page.
    _expectScreen(t, find.text('Quiz Complete'));
    expect(find.text('Exit Quiz'), findsNothing);
  });

  testWidgets('timer ends while the question palette is open', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    await t.tap(find.byIcon(Icons.grid_view_rounded));
    await t.pumpAndSettle();

    _clock = _clock.add(const Duration(seconds: 61));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    _expectScreen(t, find.text('Quiz Complete'));
    expect(find.text('Questions'), findsNothing);
    await _back(t);
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('timer ends while the submit dialog is open', (t) async {
    await _boot(t);
    await _startFlutterQuiz(t);
    for (var i = 0; i < 4; i++) {
      await t.tap(find.text('Next Question'));
      await t.pumpAndSettle();
    }
    await t.tap(find.text('Submit Quiz'));
    await t.pumpAndSettle();

    _clock = _clock.add(const Duration(seconds: 61));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    _expectScreen(t, find.text('Quiz Complete'));
    expect(find.text('Submit quiz?'), findsNothing);
    // Exactly one attempt must have been saved.
    await t.tap(find.text('Back to Home'));
    await t.pumpAndSettle();
    expect(find.text('1'), findsWidgets);
  });
  guardTests();
}

void guardTests() {
  testWidgets('double tap on a category pushes only one quiz page', (t) async {
    await _boot(t);
    final card = find.text('Flutter & Dart');
    await t.tap(card);
    await t.tap(card, warnIfMissed: false);
    await t.pumpAndSettle();
    expect(find.text('Question 1 of 5'), findsOneWidget);
    await _back(t);
    await t.tap(find.text('Confirm'));
    await t.pumpAndSettle();
    // One back-out is enough to be home: there was only one quiz page.
    _expectScreen(t, find.textContaining('Welcome back'));
  });

  testWidgets('unknown route and missing attempt fall back to Home', (t) async {
    await _boot(t);
    final router = GoRouter.of(t.element(find.byType(Scaffold).first));
    router.go('/does-not-exist');
    await t.pumpAndSettle();
    _expectScreen(t, find.textContaining('Welcome back'));

    router.go('/result/not-a-real-id');
    await t.pumpAndSettle();
    _expectScreen(t, find.textContaining('Welcome back'));

    router.go('/review/not-a-real-id');
    await t.pumpAndSettle();
    _expectScreen(t, find.textContaining('Welcome back'));

    router.go('/quiz'); // no Quiz in `extra`
    await t.pumpAndSettle();
    _expectScreen(t, find.textContaining('Welcome back'));
  });
}
