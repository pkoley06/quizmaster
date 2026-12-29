import 'dart:io';

import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show AssetBundle, ByteData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quizmaster/app.dart';
import 'package:quizmaster/core/providers.dart';
import 'package:quizmaster/data/datasources/quiz_local_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Reads the JSON synchronously from disk so tests do not depend on real async
/// asset IO.
class _FileBundle extends AssetBundle {
  @override
  Future<ByteData> load(String key) => throw UnimplementedError();
  @override
  Future<String> loadString(String key, {bool cache = true}) =>
      SynchronousFuture(File(key).readAsStringSync());
}

Future<void> _boot(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      quizLocalSourceProvider
          .overrideWithValue(QuizLocalSource(bundle: _FileBundle())),
    ],
    child: const QuizMasterApp(),
  ));
  await tester.pump(const Duration(seconds: 2)); // splash
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('play a category quiz -> result -> review -> history', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await _boot(tester);

    expect(find.textContaining('Welcome back'), findsOneWidget);
    await tester.tap(find.text('Flutter & Dart'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 5'), findsOneWidget);

    // Q1: correct answer (StatelessWidget), then walk to the end skipping the rest.
    await tester.tap(find.text('StatelessWidget'));
    await tester.pump();
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('Next Question'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Submit Quiz'));
    await tester.pumpAndSettle();
    expect(find.textContaining('4 question(s)'), findsOneWidget);
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Quiz Complete'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);

    await tester.tap(find.text('Review Answers'));
    await tester.pumpAndSettle();
    expect(find.text('Answer Review'), findsOneWidget);
    expect(find.textContaining('Explanation:'), findsWidgets);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsWidgets); // quizzes taken
    await tester.tap(find.text('History').last);
    await tester.pumpAndSettle();
    expect(find.text('Quiz History'), findsOneWidget);
    expect(find.text('1/5'), findsOneWidget);
  });

  testWidgets('language and dark mode switch from settings', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await _boot(tester);

    await tester.tap(find.text('QM'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);

    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();
    expect(find.text('सेटिंग्स'), findsWidgets);
    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();
    expect(find.text('সেটিংস'), findsWidgets);
  });
}
