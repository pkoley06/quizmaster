import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show AssetBundle, ByteData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:quizmaster/app.dart';
import 'package:quizmaster/core/providers.dart';
import 'package:quizmaster/core/utils/result_calculator.dart';
import 'package:quizmaster/data/datasources/quiz_local_source.dart';
import 'package:quizmaster/data/models/quiz.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FileBundle extends AssetBundle {
  @override
  Future<ByteData> load(String key) => throw UnimplementedError();
  @override
  Future<String> loadString(String key, {bool cache = true}) =>
      SynchronousFuture(File(key).readAsStringSync());
}

/// Walks every screen at small widths / large text / each language / both
/// themes and fails on any RenderFlex overflow or other framework exception.
Future<void> _sweep(
  WidgetTester t, {
  required Size size,
  required double textScale,
  required String lang,
  required bool dark,
}) async {
  t.view.physicalSize = size * 2;
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  t.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);

  final quizzes = (jsonDecode(File('assets/data/quizzes.json').readAsStringSync())['quizzes'] as List)
      .cast<Map<String, dynamic>>()
      .map(Quiz.fromJson)
      .toList();
  final attempt = ResultCalculator.build(
      quiz: quizzes[0], answers: [1, 0, null, 2, 2], timeTakenSeconds: 33, now: DateTime(2026, 12, 28));
  SharedPreferences.setMockInitialValues({
    'quiz_history_v1': jsonEncode([attempt.toJson()]),
    'language_code': lang,
    if (dark) 'theme_mode': 'dark',
  });
  final prefs = await SharedPreferences.getInstance();

  await t.pumpWidget(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      quizLocalSourceProvider.overrideWithValue(QuizLocalSource(bundle: _FileBundle())),
    ],
    child: const QuizMasterApp(),
  ));

  Future<void> settle() async {
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
  }

  await t.pump(const Duration(seconds: 2));
  await settle(); // home

  final router = GoRouter.of(t.element(find.byType(Scaffold).first));
  router.go('/history');
  await settle();
  router.push('/settings');
  await settle();
  router.go('/review/${attempt.id}');
  await settle();
  router.go('/result/${attempt.id}?timeout=1');
  await t.pump(const Duration(milliseconds: 500));
  expect(t.takeException(), isNull);
  await t.pump(const Duration(seconds: 5));
  await settle();

  // Quiz page with the exit dialog and palette sheet open.
  router.go('/home');
  await settle();
  final cat = find.text(quizzes[0].title.resolve(lang));
  await t.scrollUntilVisible(cat, 150, scrollable: find.byType(Scrollable).first);
  await t.ensureVisible(cat);
  await t.pumpAndSettle();
  await t.tap(cat);
  await settle();
  await t.tap(find.byIcon(Icons.grid_view_rounded));
  await settle();
  await t.tapAt(const Offset(10, 10));
  await settle();
  await t.tap(find.byIcon(Icons.close_rounded));
  await settle();
}

void main() {
  for (final lang in ['en', 'hi', 'bn']) {
    for (final cfg in [
      (const Size(320, 640), 1.0, false),
      (const Size(360, 740), 1.6, true),
      (const Size(411, 900), 1.3, false),
    ]) {
      testWidgets('no overflow: $lang ${cfg.$1} x${cfg.$2} dark=${cfg.$3}', (t) async {
        await _sweep(t, size: cfg.$1, textScale: cfg.$2, lang: lang, dark: cfg.$3);
      });
    }
  }
}
