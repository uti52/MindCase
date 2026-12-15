import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Small, locally painted noir scene: rainy skyline, desk lamp and detective silhouette.
/// No network image is required, keeping the home screen crisp and offline-friendly.
class NoirArtwork extends StatelessWidget {
  const NoirArtwork({super.key, this.opacity = 1});
  final double opacity;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: Opacity(
        opacity: opacity,
        child: const CustomPaint(painter: _NoirScenePainter()),
      ),
    ),
  );
}

class _NoirScenePainter extends CustomPainter {
  const _NoirScenePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final moon = Paint()..color = AppColors.goldSoft.withValues(alpha: .72);
    final skyline = Paint()
      ..color = const Color(0xFF111A18).withValues(alpha: .78);
    final skylineBack = Paint()
      ..color = const Color(0xFF718071).withValues(alpha: .20);
    final window = Paint()
      ..color = AppColors.detectiveGold.withValues(alpha: .48);
    final coat = Paint()..color = const Color(0xFF101715);
    final hat = Paint()..color = const Color(0xFF0A100F);
    final rain = Paint()
      ..color = AppColors.mistWhite.withValues(alpha: .18)
      ..strokeWidth = 1;

    canvas.drawCircle(Offset(w * .73, h * .23), w * .15, moon);

    final back = Path()
      ..moveTo(0, h * .70)
      ..lineTo(0, h * .48)
      ..lineTo(w * .12, h * .48)
      ..lineTo(w * .12, h * .38)
      ..lineTo(w * .23, h * .38)
      ..lineTo(w * .23, h * .56)
      ..lineTo(w * .34, h * .56)
      ..lineTo(w * .34, h * .31)
      ..lineTo(w * .48, h * .31)
      ..lineTo(w * .48, h * .52)
      ..lineTo(w * .61, h * .52)
      ..lineTo(w * .61, h * .42)
      ..lineTo(w * .75, h * .42)
      ..lineTo(w * .75, h * .56)
      ..lineTo(w, h * .56)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(back, skylineBack);

    final front = Path()
      ..moveTo(0, h * .76)
      ..lineTo(0, h * .62)
      ..lineTo(w * .16, h * .62)
      ..lineTo(w * .16, h * .71)
      ..lineTo(w * .28, h * .71)
      ..lineTo(w * .28, h * .55)
      ..lineTo(w * .40, h * .55)
      ..lineTo(w * .40, h * .72)
      ..lineTo(w * .56, h * .72)
      ..lineTo(w * .56, h * .61)
      ..lineTo(w * .68, h * .61)
      ..lineTo(w * .68, h * .73)
      ..lineTo(w * .83, h * .73)
      ..lineTo(w * .83, h * .58)
      ..lineTo(w, h * .58)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(front, skyline);

    for (var row = 0; row < 3; row++) {
      for (var col = 0; col < 8; col++) {
        final x = w * (.045 + col * .12);
        final y = h * (.67 + row * .075);
        if ((row + col) % 3 != 0) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(x, y, 3, 5),
              const Radius.circular(1),
            ),
            window,
          );
        }
      }
    }

    // Rain strokes add movement without a costly animation.
    for (var i = 0; i < 17; i++) {
      final x = w * (i / 17);
      canvas.drawLine(Offset(x, h * .05), Offset(x - 5, h * .30), rain);
    }

    // Detective silhouette in the foreground.
    final shoulder = Path()
      ..moveTo(w * .25, h)
      ..quadraticBezierTo(w * .27, h * .73, w * .43, h * .70)
      ..lineTo(w * .58, h * .70)
      ..quadraticBezierTo(w * .76, h * .75, w * .79, h)
      ..close();
    canvas.drawPath(shoulder, coat);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * .51, h * .60),
        width: w * .22,
        height: h * .25,
      ),
      coat,
    );
    final brim = Path()
      ..moveTo(w * .36, h * .51)
      ..quadraticBezierTo(w * .50, h * .45, w * .66, h * .52)
      ..quadraticBezierTo(w * .51, h * .57, w * .36, h * .51)
      ..close();
    canvas.drawPath(brim, hat);
    final crown = Path()
      ..moveTo(w * .41, h * .50)
      ..quadraticBezierTo(w * .40, h * .34, w * .51, h * .34)
      ..quadraticBezierTo(w * .62, h * .34, w * .62, h * .50)
      ..close();
    canvas.drawPath(crown, hat);

    // Fine warm rim light gives the silhouette a hand-crafted poster feel.
    final rim = Paint()
      ..color = AppColors.detectiveGold.withValues(alpha: .52)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawArc(
      Rect.fromLTWH(w * .405, h * .34, w * .22, h * .30),
      3.2,
      2.6,
      false,
      rim,
    );
  }

  @override
  bool shouldRepaint(covariant _NoirScenePainter oldDelegate) => false;
}
