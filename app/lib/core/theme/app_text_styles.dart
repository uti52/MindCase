import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'app_typography.dart';

abstract final class AppText {
  static const TextStyle display = TextStyle(
    fontFamily: 'Courier Prime',
    fontSize: 36,
    fontWeight: FontWeight.w700,
    height: 1.15,
    color: AppColors.white,
  );

  static const TextStyle h1 = TextStyle(
    fontFamily: 'Courier Prime',
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.white,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: 'Courier Prime',
    fontSize: 23,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const TextStyle title = TextStyle(
    fontFamily: 'Courier Prime',
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const TextStyle body = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    height: 1.5,
    color: AppColors.white,
  );

  static const TextStyle small = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    height: 1.5,
    color: AppColors.muted,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: 'Inter',
    fontSize: 11,
    color: AppColors.muted,
  );

  static const TextStyle label = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.orange,
  );

  static const TextStyle mono = TextStyle(
    fontFamily: 'Courier Prime',
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1,
    color: AppColors.goldSoft,
  );

  static const TextStyle error = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    color: AppColors.errorText,
  );

  // SPECIAL ELITE
  static TextStyle special({double size = 28, Color color = AppColors.navy}) {
    return AppTypography.specialElite(size: size, color: color);
  }

  // COURIER PRIME
  static TextStyle courier({
    double size = 24,
    Color color = AppColors.navy,
    FontWeight weight = FontWeight.w700,
  }) {
    return AppTypography.courier(size: size, color: color, weight: weight);
  }

  // INTER
  static TextStyle inter({
    double size = 14,
    Color color = AppColors.navy,
    FontWeight weight = FontWeight.w400,
  }) {
    return AppTypography.inter(size: size, color: color, weight: weight);
  }

  // CAVEAT
  static TextStyle caveat({
    double size = 26,
    Color color = AppColors.navy,
    FontWeight weight = FontWeight.w600,
  }) {
    return AppTypography.caveat(size: size, color: color, weight: weight);
  }
}
