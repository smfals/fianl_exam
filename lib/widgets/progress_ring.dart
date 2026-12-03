// 圆形进度环：CustomPaint + AnimationController
import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double progress;    // 0.0 ~ 1.0
  final double size;
  final double strokeWidth;
  final Color? color;
  final Color? bgColor;
  final Widget? child;

  const ProgressRing({
    super.key,
    required this.progress,
    this.size = 200,
    this.strokeWidth = 14,
    this.color,
    this.bgColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    final bg = bgColor ?? c.withOpacity(0.15);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: progress.clamp(0.0, 1.0)),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (_, p, child) {
        return SizedBox(
          width: size, height: size,
          child: CustomPaint(
            painter: _RingPainter(p, c, bg, strokeWidth),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color color, bgColor;
  final double strokeWidth;

  _RingPainter(this.progress, this.color, this.bgColor, this.strokeWidth);

  @override
  void paint(Canvas canvas, Size size) {
    final paintBg = Paint()
      ..color = bgColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final paintFg = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    canvas.drawCircle(center, radius, paintBg);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159265 * 0.5,
      3.14159265 * 2 * progress,
      false,
      paintFg,
    );
  }

  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
