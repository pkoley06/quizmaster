import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../core/theme/app_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/l10n_ext.dart';
import '../../core/utils/quiz_icons.dart';
import '../../core/utils/result_calculator.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/small_widgets.dart';
import '../../data/models/quiz.dart';
import '../history/history_provider.dart';
import '../quiz/quiz_launcher.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.appColors;
    final history = ref.watch(historyProvider);
    final quizzes = ref.watch(quizzesProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.page, AppSpacing.lg, AppSpacing.page, 36),
          children: [
            Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.welcomeBack, style: context.bodyMuted),
                  const SizedBox(height: 2),
                  Text(l.appName, style: context.pageTitle),
                ]),
              ),
              const SizedBox(width: AppSpacing.md),
              _Avatar(onTap: () => context.push('/settings'), label: l.settings),
            ]),
            const SizedBox(height: AppSpacing.xl),
            _Hero(onStart: () => startQuizNow(context, ref, Quiz.quickId)),
            const SizedBox(height: AppSpacing.lg),
            Row(children: [
              Expanded(
                child: StatCard(
                  icon: Icons.assignment_outlined,
                  iconBg: c.brandSoft,
                  iconColor: c.brand,
                  label: l.quizzesTaken,
                  value: '${history.length}',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: StatCard(
                  icon: Icons.trending_up_rounded,
                  iconBg: c.successContainer,
                  iconColor: c.success,
                  label: l.avgScore,
                  value: '${ResultCalculator.averagePercent(history)}%',
                ),
              ),
            ]),
            const SizedBox(height: AppSpacing.xxl),
            Row(children: [
              Expanded(child: Text(l.chooseCategory, style: context.sectionTitle)),
              InkWell(
                onTap: () => context.go('/history'),
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  child: Text(l.seeHistory,
                      style: TextStyle(
                          color: c.brand, fontSize: 13, fontWeight: FontWeight.w800)),
                ),
              ),
            ]),
            const SizedBox(height: AppSpacing.md),
            quizzes.when(
              loading: () => const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator())),
              error: (_, _) => Column(children: [
                Text(l.loadError, style: context.bodyMuted),
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l.retry,
                  style: AppButtonStyle.outline,
                  height: 46,
                  onPressed: () => ref.invalidate(quizzesProvider),
                ),
              ]),
              data: (list) => _CategoryGrid(quizzes: list),
            ),
          ],
        ),
      ),
    );
  }
}

/// "QM" avatar: opens Settings (theme + language).
class _Avatar extends StatelessWidget {
  const _Avatar({required this.onTap, required this.label});
  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: c.card,
        shape: CircleBorder(side: BorderSide(color: c.brand, width: 2)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 46,
            height: 46,
            child: Center(
              child: Text('QM',
                  style: TextStyle(
                      color: c.brand, fontSize: 13, fontWeight: FontWeight.w800)),
            ),
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.appColors;
    return Container(
      decoration: BoxDecoration(
        gradient: c.heroGradient,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        boxShadow: c.brandShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        child: Stack(children: [
          PositionedDirectional(
            top: -40,
            end: -30,
            child: _Bubble(size: 140, alpha: .10),
          ),
          PositionedDirectional(
            bottom: -44,
            start: 70,
            child: _Bubble(size: 100, alpha: .08),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl - 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              StatusChip(
                label: l.dailyChallenge,
                bg: Colors.white.withValues(alpha: .2),
                fg: Colors.white,
                fontSize: 10.5,
              ),
              const SizedBox(height: AppSpacing.md + 2),
              Text(l.readyToTest,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      height: 1.25,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: AppSpacing.sm),
              Text(l.quickMeta(5, 60),
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: .85),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500)),
              const SizedBox(height: AppSpacing.xl),
              _HeroButton(label: l.startQuickQuiz, onTap: onStart),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.alpha});
  final double size, alpha;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            shape: BoxShape.circle, color: Colors.white.withValues(alpha: alpha)),
      );
}

/// White pill button on the gradient hero.
class _HeroButton extends StatelessWidget {
  const _HeroButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(AppRadius.md);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: shape,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: .15),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: shape,
        child: InkWell(
          onTap: onTap,
          borderRadius: shape,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.play_arrow_rounded, size: 18, color: AppBrand.indigo),
              const SizedBox(width: 6),
              Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: AppBrand.indigo,
                        fontSize: 14,
                        fontWeight: FontWeight.w800)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({required this.quizzes});
  final List<Quiz> quizzes;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < quizzes.length; i += 2) {
      rows.add(IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: _CategoryCard(quiz: quizzes[i])),
          const SizedBox(width: AppSpacing.md),
          Expanded(
              child: i + 1 < quizzes.length
                  ? _CategoryCard(quiz: quizzes[i + 1])
                  : const SizedBox()),
        ]),
      ));
      rows.add(const SizedBox(height: AppSpacing.md));
    }
    return Column(children: rows);
  }
}

class _CategoryCard extends ConsumerWidget {
  const _CategoryCard({required this.quiz});
  final Quiz quiz;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.appColors;
    final (chipBg, chipFg) = quizChipColors(quiz.id, c);
    return AppCard(
      radius: AppRadius.xl - 2,
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: () => startQuizNow(context, ref, quiz.id),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        GradientIconTile(icon: quizIcon(quiz.icon), gradient: quizGradient(quiz.id, c)),
        const SizedBox(height: AppSpacing.lg),
        Text(context.tr(quiz.title), style: context.cardTitle),
        const SizedBox(height: 4),
        Text(context.tr(quiz.subtitle),
            style: context.bodyMuted.copyWith(fontSize: 12)),
        const Spacer(),
        const SizedBox(height: AppSpacing.md),
        // Wrap (not Row) so narrow cards / large text never overflow.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            StatusChip(
                label: l.questionsShort(quiz.questions.length),
                bg: chipBg,
                fg: chipFg,
                fontSize: 11),
            Text(l.minShort((quiz.durationSeconds / 60).ceil()),
                style: context.caption),
          ],
        ),
      ]),
    );
  }
}
