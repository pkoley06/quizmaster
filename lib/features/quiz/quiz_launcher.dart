import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../core/utils/l10n_ext.dart';

bool _starting = false;

/// Starts [quizId] immediately (Quick Quiz, category card, Retake).
///
/// - [replace] = true uses `go`, making the quiz the root of the stack (used by
///   Retake, where the Result page is being left for good).
/// - Guarded against double taps: a second tap while the first is resolving
///   would otherwise push two quiz pages (two sessions, two timers).
Future<void> startQuizNow(BuildContext context, WidgetRef ref, String quizId,
    {bool replace = false}) async {
  if (_starting) return;
  _starting = true;
  try {
    final quiz = await resolveQuiz(ref, quizId);
    if (!context.mounted) return;
    if (replace) {
      context.go('/quiz', extra: quiz);
    } else {
      context.push('/quiz', extra: quiz);
    }
  } catch (_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.loadError)));
  } finally {
    // Released after the route change has been requested.
    Future<void>.delayed(const Duration(milliseconds: 400), () => _starting = false);
  }
}
