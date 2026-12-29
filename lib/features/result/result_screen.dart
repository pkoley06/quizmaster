import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/l10n_ext.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/score_ring.dart';
import '../../core/widgets/small_widgets.dart';
import '../history/history_provider.dart';
import '../quiz/quiz_launcher.dart';

class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({super.key, required this.attemptId, this.timedOut = false});
  final String attemptId;

  /// True when the countdown ended the quiz: shows the dark "Time is up" banner.
  final bool timedOut;

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  Timer? _bannerTimer;
  late bool _showBanner = widget.timedOut;

  @override
  void initState() {
    super.initState();
    if (_showBanner) {
      _bannerTimer = Timer(const Duration(seconds: 4), () {
        if (mounted) setState(() => _showBanner = false);
      });
    }
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.appColors;
    final a = ref.watch(attemptByIdProvider(widget.attemptId));
    if (a == null) {
      return Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.page),
            child: SquareIconButton(
                icon: Icons.chevron_left_rounded,
                tooltip: l.backHome,
                onPressed: () => context.go('/home')),
          ),
          leadingWidth: 64,
        ),
        body: EmptyState(icon: Icons.search_off_rounded, title: l.notFound),
      );
    }
    final date = DateFormat.yMMMd(context.langCode).format(a.date);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go('/home');
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(children: [
            ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.page, AppSpacing.xl, AppSpacing.page, AppSpacing.xxl),
              children: [
                // Pass / fail chip; hidden while the time-up banner covers it.
                SizedBox(
                  height: 44,
                  child: Center(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: _showBanner ? 0 : 1,
                      child: StatusChip(
                        label: a.passed ? l.passedMsg : l.keepPracticing,
                        bg: a.passed ? c.successContainer : c.dangerContainer,
                        fg: a.passed ? c.onSuccess : c.danger,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(l.quizComplete,
                    textAlign: TextAlign.center, style: context.screenTitle),
                const SizedBox(height: 4),
                Text('${context.tr(a.quizTitle)} • $date',
                    textAlign: TextAlign.center, style: context.bodyMuted),
                const SizedBox(height: AppSpacing.xl),
                AppCard(
                  radius: AppRadius.xxl,
                  padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xxl, horizontal: AppSpacing.lg),
                  child: Column(children: [
                    ScoreRing(
                        percent: a.percent, caption: l.scoreOf(a.correct, a.total)),
                    const SizedBox(height: AppSpacing.xl),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg, vertical: 9),
                      decoration: BoxDecoration(
                        color: c.cardAlt.withValues(alpha: c.isDark ? 1 : .6),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.access_time_rounded, size: 16, color: c.brand),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text.rich(
                            TextSpan(children: [
                              TextSpan(
                                  text: '${l.timeTaken} ',
                                  style: context.bodyMuted
                                      .copyWith(fontWeight: FontWeight.w600)),
                              TextSpan(
                                  text: l.secondsShort(a.timeTakenSeconds),
                                  style: context.body
                                      .copyWith(fontWeight: FontWeight.w800)),
                            ]),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ]),
                    ),
                  ]),
                ),
                const SizedBox(height: AppSpacing.md + 2),
                Row(children: [
                  Expanded(
                    child: CountTile(
                        count: a.correct,
                        label: l.correct,
                        bg: c.successContainer,
                        fg: c.success,
                        border: c.successBorder),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CountTile(
                        count: a.wrong,
                        label: l.wrong,
                        bg: c.dangerContainer,
                        fg: c.danger,
                        border: c.dangerBorder),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CountTile(
                        count: a.skipped,
                        label: l.skipped,
                        bg: c.warningContainer,
                        fg: c.warning,
                        border: c.warningBorder),
                  ),
                ]),
                const SizedBox(height: AppSpacing.xl),
                AppButton(
                  label: l.reviewAnswers,
                  icon: Icons.check_circle_outline_rounded,
                  onPressed: () => context.push('/review/${a.id}'),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(children: [
                  Expanded(
                    child: AppButton(
                      label: l.retakeQuiz,
                      style: AppButtonStyle.outline,
                      height: 50,
                      onPressed: () =>
                          startQuizNow(context, ref, a.quizId, replace: true),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppButton(
                      label: l.backHome,
                      style: AppButtonStyle.soft,
                      height: 50,
                      onPressed: () => context.go('/home'),
                    ),
                  ),
                ]),
              ],
            ),
            // Dark "Time is up" toast, as in the reference.
            PositionedDirectional(
              top: AppSpacing.md,
              start: AppSpacing.page,
              end: AppSpacing.page,
              child: IgnorePointer(
                child: AnimatedSlide(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  offset: _showBanner ? Offset.zero : const Offset(0, -1.6),
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _showBanner ? 1 : 0,
                    child: Semantics(
                      liveRegion: true,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: c.isDark ? c.cardAlt : AppColors.light.text,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          border: c.isDark ? Border.all(color: c.border) : null,
                          boxShadow: c.isDark ? null : c.brandShadow,
                        ),
                        child: Text(l.timeUp,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
