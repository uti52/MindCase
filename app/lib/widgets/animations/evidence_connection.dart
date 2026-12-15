import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class EvidenceConnection extends StatelessWidget {
  final Offset start;
  final Offset end;

  const EvidenceConnection({super.key, required this.start, required this.end});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),

        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 800),

        curve: Curves.easeInOutCubic,

        builder: (context, value, child) {
          return CustomPaint(
            painter: ConnectionPainter(start: start, end: end, progress: value),

            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

class ConnectionPainter extends CustomPainter {
  final Offset start;
  final Offset end;
  final double progress;

  ConnectionPainter({
    required this.start,
    required this.end,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final currentEnd = Offset.lerp(start, end, progress)!;

    // Soft shadow
    final shadow = Paint()
      ..color = AppColors.orange.withValues(alpha: 0.20)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(start, currentEnd, shadow);

    // Main evidence connection
    final line = Paint()
      ..color = AppColors.orange
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(start, currentEnd, line);

    // Connection pins
    final pin = Paint()..color = AppColors.orange;

    canvas.drawCircle(start, 4, pin);

    canvas.drawCircle(currentEnd, 4, pin);
  }

  @override
  bool shouldRepaint(covariant ConnectionPainter oldDelegate) {
    return oldDelegate.start != start ||
        oldDelegate.end != end ||
        oldDelegate.progress != progress;
  }
}
