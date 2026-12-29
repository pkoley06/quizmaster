import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/quiz.dart';
import '../../features/history/history_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/quiz/quiz_screen.dart';
import '../../features/result/result_screen.dart';
import '../../features/review/review_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/history/history_provider.dart';

/// Page that slides in from the *end* edge: from the right in LTR and from the
/// left in RTL, so forward navigation always follows the reading direction.
CustomTransitionPage<void> _slidePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 280),
    reverseTransitionDuration: const Duration(milliseconds: 240),
    transitionsBuilder: (context, animation, secondary, child) {
      final rtl = Directionality.of(context) == TextDirection.rtl;
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return SlideTransition(
        position: Tween(begin: Offset(rtl ? -1 : 1, 0), end: Offset.zero)
            .animate(curved),
        child: child,
      );
    },
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    // Any routing error (bad link, malformed state) lands on Home instead of
    // an empty navigator.
    onException: (_, state, router) => router.go('/home'),
    // Result/Review need a saved attempt; without one there is nothing to show.
    redirect: (_, state) {
      final loc = state.uri.path;
      final m = RegExp(r'^/(result|review)/(.+)$').firstMatch(loc);
      if (m != null) {
        final found = ref.read(historyProvider).any((a) => a.id == m.group(2));
        if (!found) return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/history', builder: (_, _) => const HistoryScreen()),
          ]),
        ],
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (_, s) => _slidePage(s, const SettingsScreen()),
      ),
      GoRoute(
        path: '/quiz',
        // The playable Quiz is passed as `extra`; without it (e.g. a restored
        // route) there is nothing to play, so go home.
        redirect: (_, s) => s.extra is Quiz ? null : '/home',
        pageBuilder: (_, s) => _slidePage(s, QuizScreen(quiz: s.extra as Quiz)),
      ),
      GoRoute(
        path: '/result/:id',
        pageBuilder: (_, s) => _slidePage(
          s,
          ResultScreen(
            attemptId: s.pathParameters['id']!,
            timedOut: s.uri.queryParameters['timeout'] == '1',
          ),
        ),
      ),
      GoRoute(
        path: '/review/:id',
        pageBuilder: (_, s) =>
            _slidePage(s, ReviewScreen(attemptId: s.pathParameters['id']!)),
      ),
    ],
  );
});

/// Leaves the quiz/result flow: pop if possible, otherwise go home. Never
/// pops the last page, so the navigator can't end up empty (blank screen).
void leaveToHome(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go('/home');
  }
}

/// Closes dialogs / bottom sheets (routes that are not pages) so they can't be
/// left floating over a different page when navigation replaces the stack
/// (e.g. the timer auto-submits while a dialog is open).
void dismissOverlays(BuildContext context) {
  Navigator.of(context, rootNavigator: true)
      .popUntil((route) => route.settings is Page || route.isFirst);
}

