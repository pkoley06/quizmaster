import 'package:flutter/material.dart';

import '../theme/app_text.dart';
import '../theme/app_theme.dart';

enum OptionState { idle, selected, correct, wrong }

/// Answer option. Used while playing (lettered, tappable) and in review
/// (compact, no letter, read-only with ✓ / ✕).
class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.label,
    this.letter,
    this.state = OptionState.idle,
    this.onTap,
    this.compact = false,
  });

  final String? letter;
  final String label;
  final OptionState state;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final radius =
        BorderRadius.circular(compact ? AppRadius.md - 2 : AppRadius.lg - 2);

    final (bg, border, fg) = switch (state) {
      OptionState.idle => (
          compact ? c.cardAlt.withValues(alpha: c.isDark ? 1 : .55) : c.card,
          compact ? c.border.withValues(alpha: .6) : c.border,
          compact ? c.textMuted : c.text
        ),
      OptionState.selected => (c.brandSoft, c.brand, c.onBrandSoft),
      OptionState.correct => (c.successContainer, c.success, c.onSuccess),
      OptionState.wrong => (c.dangerContainer, c.danger, c.onDanger),
    };

    final trailing = switch (state) {
      OptionState.correct => Icon(Icons.check_rounded, color: c.success, size: 20),
      OptionState.wrong => Icon(Icons.close_rounded, color: c.danger, size: 20),
      _ => null,
    };

    final emphasised = state != OptionState.idle;
    return Semantics(
      button: onTap != null,
      selected: state == OptionState.selected,
      label: letter == null ? label : '$letter. $label',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: radius,
          border: Border.all(color: border, width: emphasised ? 1.5 : 1),
          boxShadow: !compact && state == OptionState.idle ? c.cardShadow : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                  horizontal: compact ? 14 : 12, vertical: compact ? 12 : 10),
              child: Row(children: [
                if (letter != null) ...[
                  _LetterBox(letter: letter!, selected: state == OptionState.selected),
                  const SizedBox(width: AppSpacing.md),
                ],
                Expanded(
                  child: Text(label,
                      style: context.body.copyWith(
                          fontSize: compact ? 13.5 : 15,
                          color: fg,
                          fontWeight:
                              emphasised ? FontWeight.w800 : FontWeight.w500)),
                ),
                if (trailing != null) ...[
                  const SizedBox(width: AppSpacing.sm),
                  trailing,
                ],
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _LetterBox extends StatelessWidget {
  const _LetterBox({required this.letter, required this.selected});
  final String letter;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: selected ? c.gradient : null,
        color: selected ? null : c.cardAlt,
        borderRadius: BorderRadius.circular(AppRadius.sm - 2),
      ),
      child: Text(letter,
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: selected ? Colors.white : c.textMuted)),
    );
  }
}
