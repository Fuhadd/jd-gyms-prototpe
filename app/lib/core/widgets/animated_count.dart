import 'package:flutter/material.dart';

import 'motion.dart';

/// A whole number that counts to its new value when it changes (the live gym count).
class AnimatedCount extends StatelessWidget {
  const AnimatedCount(
    this.value, {
    super.key,
    required this.style,
    this.semanticsSuffix,
  });
  final int value;
  final TextStyle style;
  final String? semanticsSuffix;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsSuffix == null ? '$value' : '$value $semanticsSuffix',
      liveRegion: true,
      excludeSemantics: true,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: value.toDouble()),
        duration: Motion.of(context, const Duration(milliseconds: 600)),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => Text('${v.round()}', style: style),
      ),
    );
  }
}

/// A green tick that draws itself in, used when a booking succeeds.
class TickAnimation extends StatefulWidget {
  const TickAnimation({
    super.key,
    this.size = 72,
    required this.color,
    required this.background,
  });
  final double size;
  final Color color;
  final Color background;

  @override
  State<TickAnimation> createState() => _TickAnimationState();
}

class _TickAnimationState extends State<TickAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _c.value = 1;
    } else if (_c.value == 0) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final scale = Curves.easeOutBack.transform(
          (_c.value * 1.6).clamp(0, 1),
        );
        return Transform.scale(
          scale: .6 + .4 * scale,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: widget.background,
              shape: BoxShape.circle,
            ),
            child: CustomPaint(
              painter: _TickPainter(
                progress: Curves.easeOut.transform(
                  ((_c.value - .3) / .7).clamp(0, 1),
                ),
                color: widget.color,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TickPainter extends CustomPainter {
  _TickPainter({required this.progress, required this.color});
  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final path = Path()
      ..moveTo(s * .29, s * .52)
      ..lineTo(s * .44, s * .66)
      ..lineTo(s * .72, s * .37);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * .075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final m in path.computeMetrics()) {
      canvas.drawPath(m.extractPath(0, m.length * progress), paint);
    }
  }

  @override
  bool shouldRepaint(_TickPainter old) =>
      old.progress != progress || old.color != color;
}
