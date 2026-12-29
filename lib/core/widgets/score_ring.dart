import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Circular score ring: grey track, indigo→violet progress arc.
class ScoreRing extends StatelessWidget {
  const ScoreRing({
    super.key,
    required this.percent,
    required this.caption,
    this.size = 168,
  });

  final int percent;
  final String caption;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Semantics(
      label: '$percent% $caption',
      child: SizedBox(
        width: size,
        height: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: percent / 100),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => CustomPaint(
            painter: _RingPainter(
              value: value,
              track: c.cardAlt,
              start: c.gradientStart,
              end: c.gradientEnd,
              textDirection: Directionality.of(context),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$percent%',
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                          color: c.text,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        caption,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: c.textSubtle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.value,
    required this.track,
    required this.start,
    required this.end,
    required this.textDirection,
  });
  final double value;
  final Color track, start, end;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 14.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = track,
    );
    if (value <= 0) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [start, end, start],
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);
    // Progress runs clockwise in LTR and counter-clockwise in RTL.
    final rtl = textDirection == TextDirection.rtl;
    if (rtl) {
      canvas.save();
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * value, false, paint);
    if (rtl) canvas.restore();
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value ||
      old.track != track ||
      old.start != start ||
      old.end != end ||
      old.textDirection != textDirection;
}
