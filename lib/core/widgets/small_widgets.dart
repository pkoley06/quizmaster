
import 'package:flutter/material.dart';

import '../theme/app_text.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'app_widgets.dart';

/// Countdown pill (clock + mm:ss); turns red in the last 10 seconds.
class TimerChip extends StatelessWidget {
  const TimerChip({super.key, required this.seconds});
  final int seconds;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final urgent = seconds <= 10;
    final bg = urgent ? c.dangerContainer : c.brandSoft;
    final fg = urgent ? c.danger : c.brand;
    return Semantics(
      label: formatClock(seconds),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.md - 2),
          border: Border.all(color: fg.withValues(alpha: .15)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.access_time_rounded, size: 16, color: fg),
          const SizedBox(width: 6),
          Text(formatClock(seconds),
              style: TextStyle(
                  color: fg,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()])),
        ]),
      ),
    );
  }
}

/// Small rounded label: "Passed", "Incorrect", "5 Qs", "Multiple Choice".
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    required this.bg,
    required this.fg,
    this.fontSize = 11.5,
    this.radius = AppRadius.pill,
  });
  final String label;
  final Color bg, fg;
  final double fontSize, radius;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(radius)),
        child: Text(label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: fg, fontSize: fontSize, fontWeight: FontWeight.w800)),
      );
}

/// Icon tile + label + value (Home stats).
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.iconBg,
    required this.iconColor,
  });
  final IconData icon;
  final String label, value;
  final Color iconBg, iconColor;

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.all(AppSpacing.md + 2),
        child: Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(AppRadius.md - 2)),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.bodyMuted.copyWith(fontSize: 12, height: 1.25)),
              const SizedBox(height: 2),
              Text(value, style: context.stat),
            ]),
          ),
        ]),
      );
}

/// Big number + caption tile (Correct / Wrong / Skipped).
class CountTile extends StatelessWidget {
  const CountTile({
    super.key,
    required this.count,
    required this.label,
    required this.bg,
    required this.fg,
    required this.border,
  });
  final int count;
  final String label;
  final Color bg, fg, border;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.lg - 2),
          border: Border.all(color: border),
        ),
        child: Column(children: [
          Text('$count',
              style: TextStyle(color: fg, fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: fg, fontSize: 12.5, fontWeight: FontWeight.w700)),
        ]),
      );
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, this.body});
  final IconData icon;
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxxl),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
                color: c.brandSoft, borderRadius: BorderRadius.circular(AppRadius.xl)),
            child: Icon(icon, size: 34, color: c.brand),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(title, style: context.cardTitle, textAlign: TextAlign.center),
          if (body != null) ...[
            const SizedBox(height: 6),
            Text(body!, textAlign: TextAlign.center, style: context.bodyMuted),
          ],
        ]),
      ),
    );
  }
}
