import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double section = 40;

  static const double cardRadius = 16;
  static const double inputRadius = 10;
  static const double buttonRadius = 10;
  static const double badgeRadius = 6;

  static const double buttonHeight = 48;

  static const EdgeInsets pagePadding = EdgeInsets.all(24);

  static const EdgeInsets cardPadding = EdgeInsets.all(20);

  static const EdgeInsets inputPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 16,
  );
}

// Compatibility with old MindCase widgets
abstract final class AppSpace {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;

  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;

  static const double page = 24;
  static const double card = 20;
  static const double section = 32;
}

// Border radius compatibility
abstract final class AppRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 10;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;

  static const double card = 16;
  static const double input = 10;
  static const double button = 10;
  static const double badge = 6;
  static const double pill = 999;
  static const double full = 999;
}

// Reusable spacing widget
class Gap extends StatelessWidget {
  final double size;

  const Gap(this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size);
  }
}
