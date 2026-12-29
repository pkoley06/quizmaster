import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/l10n_ext.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/small_widgets.dart';
import '../../data/models/quiz_attempt.dart';
import 'history_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  Future<bool> _confirm(BuildContext context, String title, String body) {
    final l = context.l10n;
    return showAppConfirmDialog(
      context,
      title: title,
      message: body,
      cancelLabel: l.cancel,
      confirmLabel: l.delete,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.appColors;
    final items = ref.watch(historyProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.page, AppSpacing.lg, AppSpacing.page, AppSpacing.md),
            child: _Header(
              // With large text / narrow screens the button drops below the
              // title instead of squeezing it.
              stacked: MediaQuery.textScalerOf(context).scale(10) > 12.5 ||
                  MediaQuery.sizeOf(context).width < 340,
              title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.quizHistory, style: context.screenTitle),
                const SizedBox(height: 2),
                Text(l.savedLocally, style: context.bodyMuted),
              ]),
              action: items.isEmpty
                  ? null
                  : Material(
                      color: c.dangerContainer,
                      borderRadius: BorderRadius.circular(AppRadius.md - 2),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(AppRadius.md - 2),
                        onTap: () async {
                          if (await _confirm(
                              context, l.clearHistory, l.clearHistoryBody)) {
                            ref.read(historyProvider.notifier).clear();
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          child: Text(l.clearHistory,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: c.danger,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800)),
                        ),
                      ),
                    ),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? EmptyState(
                    icon: Icons.history_rounded,
                    title: l.noHistoryTitle,
                    body: l.noHistoryBody)
                : ListView.separated(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.xxl),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
                    itemBuilder: (_, i) {
                      final a = items[i];
                      return Dismissible(
                        key: ValueKey(a.id),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (_) =>
                            _confirm(context, l.delete, l.deleteOneBody),
                        onDismissed: (_) =>
                            ref.read(historyProvider.notifier).delete(a.id),
                        background: Container(
                          alignment: AlignmentDirectional.centerEnd,
                          padding: const EdgeInsetsDirectional.only(end: AppSpacing.xl),
                          decoration: BoxDecoration(
                              color: c.dangerContainer,
                              borderRadius: BorderRadius.circular(AppRadius.lg)),
                          child: Icon(Icons.delete_outline_rounded, color: c.danger),
                        ),
                        child: _AttemptTile(attempt: a),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}

/// Title block with an optional action on the end side (or underneath when
/// [stacked]).
class _Header extends StatelessWidget {
  const _Header({required this.title, required this.stacked, this.action});
  final Widget title;
  final Widget? action;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    if (action == null) return SizedBox(width: double.infinity, child: title);
    if (stacked) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        title,
        const SizedBox(height: AppSpacing.md),
        action!,
      ]);
    }
    return Row(children: [
      Expanded(child: title),
      const SizedBox(width: AppSpacing.md),
      action!,
    ]);
  }
}

class _AttemptTile extends StatelessWidget {
  const _AttemptTile({required this.attempt});
  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.appColors;
    final a = attempt;
    final bg = a.passed ? c.successContainer : c.dangerContainer;
    final fg = a.passed ? c.success : c.danger;
    final date = DateFormat.yMMMd(context.langCode).format(a.date);
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      onTap: () => context.push('/result/${a.id}'),
      child: Row(children: [
        Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: bg, borderRadius: BorderRadius.circular(AppRadius.md)),
          child: Text('${a.percent}%',
              style: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(width: AppSpacing.md + 2),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(context.tr(a.quizTitle),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.cardTitle),
            const SizedBox(height: 3),
            Text('$date • ${l.secondsShort(a.timeTakenSeconds)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.bodyMuted.copyWith(fontSize: 12)),
          ]),
        ),
        const SizedBox(width: AppSpacing.sm),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('${a.correct}/${a.total}', style: context.stat.copyWith(fontSize: 17)),
          const SizedBox(height: 3),
          Text(a.passed ? l.passed : l.failed,
              style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w800)),
        ]),
      ]),
    );
  }
}
