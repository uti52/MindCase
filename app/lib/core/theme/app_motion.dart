import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppMotion {
  AppMotion._();

  static const fast = Duration(milliseconds: 150);

  static const normal = Duration(milliseconds: 350);

  static const slow = Duration(milliseconds: 650);

  static Widget fadeUp(Widget child, {int delay = 0}) {
    return Builder(
      builder: (context) {
        if (MediaQuery.of(context).disableAnimations) {
          return child;
        }

        return child
            .animate(delay: Duration(milliseconds: delay))
            .fadeIn(duration: normal)
            .slideY(
              begin: 0.08,
              end: 0,
              duration: normal,
              curve: Curves.easeOutCubic,
            );
      },
    );
  }

  static Widget reveal(Widget child, {int delay = 0}) {
    return Builder(
      builder: (context) {
        if (MediaQuery.of(context).disableAnimations) {
          return child;
        }

        return child
            .animate(delay: Duration(milliseconds: delay))
            .fadeIn(duration: normal)
            .scale(
              begin: const Offset(0.96, 0.96),
              end: const Offset(1, 1),
              duration: normal,
              curve: Curves.easeOutCubic,
            );
      },
    );
  }

  static Widget staggered(Widget child, int index) {
    return fadeUp(child, delay: (index * 90).clamp(0, 450).toInt());
  }

  static Widget slideMessage(Widget child, {bool isMe = false}) {
    return Builder(
      builder: (context) {
        if (MediaQuery.of(context).disableAnimations) {
          return child;
        }

        return child
            .animate()
            .fadeIn(duration: fast)
            .slideX(
              begin: isMe ? 0.12 : -0.12,
              end: 0,
              duration: normal,
              curve: Curves.easeOutCubic,
            );
      },
    );
  }
}
