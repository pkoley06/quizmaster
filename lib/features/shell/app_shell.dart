import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/l10n_ext.dart';
import '../../core/widgets/app_bottom_nav.dart';
import '../../data/models/quiz.dart';
import '../quiz/quiz_launcher.dart';

/// Hosts the Home and History tabs with the reference bottom bar
/// (Home | raised Quick button | History).
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return Scaffold(
      body: shell,
      bottomNavigationBar: AppBottomNav(
        home: AppNavItem(icon: Icons.home_rounded, label: l.navHome),
        quick: AppNavItem(icon: Icons.bolt_rounded, label: l.navQuick),
        history: AppNavItem(icon: Icons.history_rounded, label: l.navHistory),
        selectedIndex: shell.currentIndex,
        onSelect: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        onQuick: () => startQuizNow(context, ref, Quiz.quickId),
      ),
    );
  }
}
