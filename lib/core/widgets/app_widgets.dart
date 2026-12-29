import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_text.dart';
import '../theme/app_theme.dart';

/// White rounded surface with the reference border + soft shadow.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.radius = AppRadius.lg,
    this.color,
    this.borderColor,
    this.shadow = true,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? color;
  final Color? borderColor;
  final bool shadow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final shape = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? c.card,
        borderRadius: shape,
        border: Border.all(color: borderColor ?? c.border),
        boxShadow: shadow ? c.cardShadow : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: shape,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

enum AppButtonStyle { primary, outline, soft }

/// The three button looks in the reference:
/// gradient (primary), white with border (outline), grey-blue fill (soft).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.style = AppButtonStyle.primary,
    this.height = 54,
    this.radius = AppRadius.md,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonStyle style;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final enabled = onPressed != null;
    final primary = style == AppButtonStyle.primary;
    final fg = primary ? Colors.white : c.text;
    final shape = BorderRadius.circular(radius);

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18, color: fg),
          const SizedBox(width: AppSpacing.sm),
        ],
        Flexible(
          child: Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: fg, fontSize: 14.5, fontWeight: FontWeight.w800)),
        ),
      ],
    );

    return Opacity(
      opacity: enabled ? 1 : .45,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: primary ? c.gradient : null,
          color: switch (style) {
            AppButtonStyle.primary => null,
            AppButtonStyle.outline => c.card,
            AppButtonStyle.soft => c.cardAlt,
          },
          borderRadius: shape,
          border: style == AppButtonStyle.outline
              ? Border.all(color: c.border)
              : null,
          boxShadow: primary && enabled
              ? c.brandShadow
              : style == AppButtonStyle.outline
                  ? c.cardShadow
                  : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: shape,
          child: InkWell(
            onTap: onPressed,
            borderRadius: shape,
            child: SizedBox(
              height: height,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Center(child: content),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 44px rounded-square icon button (back / close in the reference headers).
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.size = 44,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final shape = BorderRadius.circular(AppRadius.md - 2);
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: c.card,
            borderRadius: shape,
            border: Border.all(color: c.border),
            boxShadow: c.cardShadow,
          ),
          child: Material(
            type: MaterialType.transparency,
            borderRadius: shape,
            child: InkWell(
              onTap: onPressed,
              borderRadius: shape,
              child: SizedBox(
                width: size,
                height: size,
                child: Icon(icon, size: 20, color: c.text),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded-square icon on a gradient (category cards).
class GradientIconTile extends StatelessWidget {
  const GradientIconTile({
    super.key,
    required this.icon,
    required this.gradient,
    this.size = 48,
  });
  final IconData icon;
  final Gradient gradient;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Icon(icon, color: Colors.white, size: size * .5),
      );
}

/// Pill used for filters and the theme / language selectors.
class AppPill extends StatelessWidget {
  const AppPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final shape = BorderRadius.circular(AppRadius.md);
    return Semantics(
      button: true,
      selected: selected,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: selected ? c.gradient : null,
          color: selected ? null : c.card,
          borderRadius: shape,
          border: selected ? null : Border.all(color: c.border),
          boxShadow: selected ? c.brandShadow : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: shape,
          child: InkWell(
            onTap: onTap,
            borderRadius: shape,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      Icon(icon,
                          size: 16, color: selected ? Colors.white : c.textMuted),
                      const SizedBox(width: 6),
                    ],
                    Flexible(
                      child: Text(label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: selected ? Colors.white : c.text)),
                    ),
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Equal-width row of [AppPill]s (theme / language choice).
class ChoicePills<T> extends StatelessWidget {
  const ChoicePills({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
  });
  final List<(T, String, IconData?)> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => Row(children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: AppPill(
              label: options[i].$2,
              icon: options[i].$3,
              selected: options[i].$1 == value,
              onTap: () => onChanged(options[i].$1),
            ),
          ),
        ],
      ]);
}

/// Thin gradient progress bar (quiz progress). Fills from the start edge, so
/// it mirrors in right-to-left layouts.
class GradientProgressBar extends StatelessWidget {
  const GradientProgressBar({super.key, required this.value});
  final double value;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: SizedBox(
        height: 8,
        child: Stack(children: [
          Positioned.fill(child: ColoredBox(color: c.cardAlt)),
          Positioned.fill(
            child: AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              alignment: AlignmentDirectional.centerStart,
              widthFactor: value.clamp(0.0, 1.0),
              child: DecoratedBox(decoration: BoxDecoration(gradient: c.gradient)),
            ),
          ),
        ]),
      ),
    );
  }
}

/// The reusable confirmation popup (exit quiz, submit, delete, clear history).
/// Blurred, dimmed backdrop; rounded card; Cancel (soft) and Confirm
/// (gradient) side by side. Resolves to true only on Confirm.
Future<bool> showAppConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
}) async {
  final result = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: cancelLabel,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (ctx, _, _) => AppConfirmDialog(
      title: title,
      message: message,
      cancelLabel: cancelLabel,
      confirmLabel: confirmLabel,
    ),
    transitionBuilder: (_, anim, _, child) => FadeTransition(
      opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
      child: ScaleTransition(
        scale: Tween(begin: .94, end: 1.0)
            .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: child,
      ),
    ),
  );
  return result ?? false;
}

class AppConfirmDialog extends StatelessWidget {
  const AppConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
  });
  final String title, message, cancelLabel, confirmLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Stack(children: [
      // Dim + blur everything behind the popup; tapping it dismisses.
      Positioned.fill(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).pop(false),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: ColoredBox(color: c.scrim.withValues(alpha: .45)),
          ),
        ),
      ),
      Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Semantics(
              scopesRoute: true,
              namesRoute: true,
              explicitChildNodes: true,
              label: title,
              child: Material(
                color: c.card,
                borderRadius: BorderRadius.circular(AppRadius.xxl),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xxl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.sectionTitle),
                      const SizedBox(height: AppSpacing.sm),
                      Text(message, style: context.bodyMuted),
                      const SizedBox(height: AppSpacing.xl),
                      Row(children: [
                        Expanded(
                          child: AppButton(
                            label: cancelLabel,
                            style: AppButtonStyle.soft,
                            height: 48,
                            onPressed: () => Navigator.of(context).pop(false),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AppButton(
                            label: confirmLabel,
                            height: 48,
                            onPressed: () => Navigator.of(context).pop(true),
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
