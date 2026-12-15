import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_typography.dart';

class DetectiveLoader extends StatefulWidget {
  final String message;

  const DetectiveLoader({super.key, this.message = 'Analyzing case files...'});

  @override
  State<DetectiveLoader> createState() => _DetectiveLoaderState();
}

class _DetectiveLoaderState extends State<DetectiveLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (MediaQuery.of(context).disableAnimations) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.message,
      liveRegion: true,

      child: Container(
        padding: const EdgeInsets.all(28),

        decoration: BoxDecoration(
          color: AppColors.navy,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: AppColors.borderStrong, width: 1),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            RepaintBoundary(
              child: AnimatedBuilder(
                animation: _controller,

                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(150, 150),

                    painter: RadarPainter(_controller.value),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            Text(
              widget.message,

              textAlign: TextAlign.center,

              style: AppTypography.courier(size: 17, color: AppColors.white),
            ),

            const SizedBox(height: 8),

            Text(
              'INVESTIGATION IN PROGRESS',

              textAlign: TextAlign.center,

              style: AppTypography.inter(size: 10, color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class RadarPainter extends CustomPainter {
  final double progress;

  RadarPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 5;

    final gridPaint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Radar circles
    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(center, radius * i / 3, gridPaint);
    }

    // Horizontal grid
    canvas.drawLine(
      center - Offset(radius, 0),
      center + Offset(radius, 0),
      gridPaint,
    );

    // Vertical grid
    canvas.drawLine(
      center - Offset(0, radius),
      center + Offset(0, radius),
      gridPaint,
    );

    final angle = progress * 2 * math.pi;

    // Radar sweep
    final sweepPaint = Paint()
      ..color = AppColors.orange.withValues(alpha: 0.20)
      ..style = PaintingStyle.fill;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      angle - math.pi / 3,
      math.pi / 3,
      true,
      sweepPaint,
    );

    // Radar scanning line
    final beamPaint = Paint()
      ..color = AppColors.orange
      ..strokeWidth = 2;

    canvas.drawLine(
      center,

      center + Offset(radius * math.cos(angle), radius * math.sin(angle)),

      beamPaint,
    );

    // Investigation markers
    final dotPaint = Paint()..color = AppColors.orange;

    canvas.drawCircle(center + const Offset(25, -30), 3, dotPaint);

    canvas.drawCircle(center + const Offset(-32, 20), 3, dotPaint);

    canvas.drawCircle(center + const Offset(16, 37), 2, dotPaint);

    // Radar center
    canvas.drawCircle(center, 3, dotPaint);
  }

  @override
  bool shouldRepaint(covariant RadarPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
