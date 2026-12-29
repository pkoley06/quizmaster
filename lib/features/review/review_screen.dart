import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/l10n_ext.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/option_tile.dart';
import '../../core/widgets/small_widgets.dart';
import '../../data/models/quiz_attempt.dart';
import '../history/history_provider.dart';

enum _Filter { all, correct, wrong, skipped }

class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.attemptId});
  final String attemptId;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  _Filter _filter = _Filter.all;

  bool _matches(QuizAttempt a, int i) {
    final ans = a.answers[i];
    return switch (_filter) {
      _Filter.all => true,
      _Filter.correct => ans == a.questions[i].correctIndex,
      _Filter.wrong => ans != null && ans != a.questions[i].correctIndex,
      _Filter.skipped => ans == null,
    };
  }

  void _back() => context.canPop() ? context.pop() : context.go('/home');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final a = ref.watch(attemptByIdProvider(widget.attemptId));
    final back = SquareIconButton(
        icon: Icons.chevron_left_rounded, tooltip: l.backHome, onPressed: _back);

    if (a == null) {
      return Scaffold(
        appBar: AppBar(
          leading: Padding(
              padding: const EdgeInsetsDirectional.only(start: AppSpacing.page),
              child: back),
          leadingWidth: 64,
        ),
        body: EmptyState(icon: Icons.search_off_rounded, title: l.notFound),
      );
    }
    final labels = {
      _Filter.all: l.filterAll,
      _Filter.correct: l.correct,
      _Filter.wrong: l.wrong,
      _Filter.skipped: l.skipped,
    };
    final indices = [for (var i = 0; i < a.total; i++) if (_matches(a, i)) i];

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.page, AppSpacing.md, AppSpacing.page, AppSpacing.md),
            child: Row(children: [
              back,
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.answerReview,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.sectionTitle.copyWith(fontSize: 19)),
                  const SizedBox(height: 2),
                  Text(
                      '${context.tr(a.quizTitle)} • ${l.correctCount(a.correct, a.total)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.bodyMuted.copyWith(fontSize: 12)),
                ]),
              ),
            ]),
          ),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
              itemCount: _Filter.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (_, i) {
                final f = _Filter.values[i];
                return AppPill(
                  label: labels[f]!,
                  selected: _filter == f,
                  onTap: () => setState(() => _filter = f),
                );
              },
            ),
          ),
          Expanded(
            child: indices.isEmpty
                ? EmptyState(icon: Icons.inbox_outlined, title: labels[_filter]!)
                : ListView.separated(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpacing.page, AppSpacing.md, AppSpacing.page, AppSpacing.xxl),
                    itemCount: indices.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
                    itemBuilder: (_, k) =>
                        _ReviewCard(attempt: a, index: indices[k]),
                  ),
          ),
        ]),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.attempt, required this.index});
  final QuizAttempt attempt;
  final int index;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.appColors;
    final q = attempt.questions[index];
    final ans = attempt.answers[index];
    final isCorrect = ans == q.correctIndex;

    final (badgeText, badgeBg, badgeFg) = ans == null
        ? (l.badgeSkipped, c.warningContainer, c.warning)
        : isCorrect
            ? (l.badgeCorrect, c.successContainer, c.success)
            : (l.badgeIncorrect, c.dangerContainer, c.danger);

    return AppCard(
      radius: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpacing.lg + 2),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text(l.questionN(index + 1),
                style: context.label.copyWith(color: c.textSubtle)),
          ),
          StatusChip(label: badgeText, bg: badgeBg, fg: badgeFg),
        ]),
        const SizedBox(height: AppSpacing.md),
        Text(context.tr(q.text), style: context.cardTitle.copyWith(fontSize: 16.5)),
        const SizedBox(height: AppSpacing.md + 2),
        for (var i = 0; i < q.options.length; i++) ...[
          OptionTile(
            compact: true,
            label: context.tr(q.options[i]),
            state: i == q.correctIndex
                ? OptionState.correct
                : i == ans
                    ? OptionState.wrong
                    : OptionState.idle,
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (ans == null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l.notAnswered,
                style: context.bodyMuted
                    .copyWith(color: c.warning, fontWeight: FontWeight.w700)),
          ),
        const SizedBox(height: 2),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md + 2),
          decoration: BoxDecoration(
            color: c.brandSoft,
            borderRadius: BorderRadius.circular(AppRadius.md - 2),
            border: Border.all(color: c.brand.withValues(alpha: .12)),
          ),
          child: Text.rich(TextSpan(children: [
            TextSpan(
                text: '${l.explanation} ',
                style: TextStyle(
                    fontWeight: FontWeight.w800, color: c.brand, fontSize: 12.5)),
            TextSpan(
                text: context.tr(q.explanation),
                style: TextStyle(
                    color: c.isDark ? c.onBrandSoft : c.textMuted,
                    fontSize: 12.5,
                    height: 1.45,
                    fontWeight: FontWeight.w500)),
          ])),
        ),
      ]),
    );
  }
}
