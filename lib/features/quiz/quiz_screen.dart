import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/l10n_ext.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/option_tile.dart';
import '../../core/widgets/small_widgets.dart';
import '../../data/models/quiz.dart';
import 'quiz_session_provider.dart';

class QuizScreen extends ConsumerWidget {
  const QuizScreen({super.key, required this.quiz});
  final Quiz quiz;

  Future<bool> _confirmExit(BuildContext context) {
    final l = context.l10n;
    return showAppConfirmDialog(
      context,
      title: l.exitTitle,
      message: l.exitBody,
      cancelLabel: l.cancel,
      confirmLabel: l.confirm,
    );
  }

  Future<void> _submit(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final session = ref.read(quizSessionProvider(quiz));
    final unanswered = session.total - session.answeredCount;
    final ok = await showAppConfirmDialog(
      context,
      title: l.submitTitle,
      message: unanswered == 0 ? l.submitBodyAll : l.submitBodyUnanswered(unanswered),
      cancelLabel: l.cancel,
      confirmLabel: l.submit,
    );
    if (ok) ref.read(quizSessionProvider(quiz).notifier).submit();
  }

  void _showPalette(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => _Palette(quiz: quiz),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.appColors;
    final s = ref.watch(quizSessionProvider(quiz));
    final notifier = ref.read(quizSessionProvider(quiz).notifier);

    // Navigate to the result as soon as the session is submitted. When the
    // timer ended the quiz, the result page shows the "Time is up" banner.
    ref.listen(quizSessionProvider(quiz), (prev, next) {
      if (prev?.attemptId == null && next.attemptId != null) {
        if (!context.mounted) return;
        dismissOverlays(context); // no dialog/sheet left over the old page
        final timedOut = next.remainingSeconds <= 0 ? '?timeout=1' : '';
        context.go('/result/${next.attemptId}$timedOut');
      }
    });

    final q = quiz.questions[s.currentIndex];
    final selected = s.answers[s.currentIndex];
    final pct = (s.progress * 100).round();
    final flagged = s.flagged.contains(s.currentIndex);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmExit(context) && context.mounted) leaveToHome(context);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.page, AppSpacing.md, AppSpacing.page, 0),
              child: Row(children: [
                SquareIconButton(
                  tooltip: l.quit,
                  icon: Icons.close_rounded,
                  onPressed: () async {
                    if (await _confirmExit(context) && context.mounted) {
                      leaveToHome(context);
                    }
                  },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                    child: Column(children: [
                      Text(context.tr(quiz.title),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.caption),
                      const SizedBox(height: 2),
                      Text(l.questionOf(s.currentIndex + 1, s.total),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.cardTitle.copyWith(fontSize: 14.5)),
                    ]),
                  ),
                ),
                TimerChip(seconds: s.remainingSeconds),
              ]),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.page, AppSpacing.lg, AppSpacing.page, 0),
              child: Column(children: [
                GradientProgressBar(value: s.progress),
                const SizedBox(height: 6),
                Row(children: [
                  Text(l.progressPct(pct), style: context.caption),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(l.autoSubmits,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: context.caption),
                  ),
                ]),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsetsDirectional.fromSTEB(
                    AppSpacing.page, AppSpacing.md, AppSpacing.page, AppSpacing.md),
                children: [
                  AppCard(
                    radius: AppRadius.xl,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Flexible(
                          child: StatusChip(
                              label: l.multipleChoice, bg: c.brandSoft, fg: c.brand),
                        ),
                        const Spacer(),
                        _ToolButton(
                          tooltip: flagged ? l.unflag : l.flagForReview,
                          icon: flagged
                              ? Icons.flag_rounded
                              : Icons.outlined_flag_rounded,
                          color: flagged ? c.warning : c.textSubtle,
                          onTap: notifier.toggleFlag,
                        ),
                        _ToolButton(
                          tooltip: l.questionPalette,
                          icon: Icons.grid_view_rounded,
                          color: c.textSubtle,
                          onTap: () => _showPalette(context),
                        ),
                      ]),
                      const SizedBox(height: AppSpacing.md),
                      Text(context.tr(q.text), style: context.questionText),
                    ]),
                  ),
                  const SizedBox(height: AppSpacing.md + 2),
                  for (var i = 0; i < q.options.length; i++) ...[
                    OptionTile(
                      letter: String.fromCharCode(65 + i),
                      label: context.tr(q.options[i]),
                      state: selected == i ? OptionState.selected : OptionState.idle,
                      onTap: () => notifier.select(i),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  const SizedBox(height: AppSpacing.sm),
                  _Dots(total: s.total, current: s.currentIndex),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.lg),
              child: Row(children: [
                Expanded(
                  flex: 2,
                  child: AppButton(
                    label: l.previous,
                    style: AppButtonStyle.outline,
                    onPressed: s.currentIndex == 0 ? null : notifier.previous,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  flex: 3,
                  child: AppButton(
                    label: s.isLast ? l.submitQuiz : l.nextQuestion,
                    onPressed: s.isLast ? () => _submit(context, ref) : notifier.next,
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onTap,
  });
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        visualDensity: VisualDensity.compact,
        constraints: const BoxConstraints.tightFor(width: 36, height: 36),
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 20, color: color),
      );
}

/// Page dots (current one is a wide gradient pill).
class _Dots extends StatelessWidget {
  const _Dots({required this.total, required this.current});
  final int total, current;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 6,
      runSpacing: 6,
      children: [
        for (var i = 0; i < total; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: i == current ? 22 : 7,
            height: 7,
            decoration: BoxDecoration(
              gradient: i == current ? c.gradient : null,
              color: i == current ? null : c.border,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
      ],
    );
  }
}

/// Bottom sheet grid: jump to any question, see answered / flagged state.
class _Palette extends ConsumerWidget {
  const _Palette({required this.quiz});
  final Quiz quiz;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.appColors;
    final s = ref.watch(quizSessionProvider(quiz));
    final n = ref.read(quizSessionProvider(quiz).notifier);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.page, 0, AppSpacing.page, AppSpacing.xl),
        child: SingleChildScrollView(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.questionPalette, style: context.sectionTitle),
                const SizedBox(height: AppSpacing.lg),
                Wrap(spacing: 10, runSpacing: 10, children: [
                  for (var i = 0; i < s.total; i++)
                    Badge(
                      isLabelVisible: s.flagged.contains(i),
                      backgroundColor: c.warning,
                      smallSize: 10,
                      child: Semantics(
                        button: true,
                        label: '${i + 1}',
                        excludeSemantics: true,
                        child: GestureDetector(
                          onTap: () {
                            n.goTo(i);
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: i == s.currentIndex ? c.gradient : null,
                              color: i == s.currentIndex
                                  ? null
                                  : s.answers[i] != null
                                      ? c.brandSoft
                                      : c.cardAlt,
                              borderRadius: BorderRadius.circular(AppRadius.md - 2),
                              border: s.answers[i] != null && i != s.currentIndex
                                  ? Border.all(color: c.brand.withValues(alpha: .4))
                                  : null,
                            ),
                            child: Text('${i + 1}',
                                style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: i == s.currentIndex
                                        ? Colors.white
                                        : s.answers[i] != null
                                            ? c.brand
                                            : c.textMuted)),
                          ),
                        ),
                      ),
                    ),
                ]),
              ]),
        ),
      ),
    );
  }
}
