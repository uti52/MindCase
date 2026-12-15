import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

abstract final class AppTypography {
  static TextStyle specialElite({
    double size = 28,
    Color color = AppColors.navy,
  }) {
    return TextStyle(
      fontFamily: 'Special Elite',
      fontSize: size,
      color: color,
      fontWeight: FontWeight.w400,
      height: 1.3,
    );
  }

  static TextStyle courier({
    double size = 24,
    Color color = AppColors.navy,
    FontWeight weight = FontWeight.w700,
  }) {
    return TextStyle(
      fontFamily: 'Courier Prime',
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: 1.3,
    );
  }

  static TextStyle inter({
    double size = 14,
    Color color = AppColors.navy,
    FontWeight weight = FontWeight.w400,
  }) {
    return TextStyle(
      fontFamily: 'Inter',
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: 1.5,
    );
  }

  static TextStyle caveat({
    double size = 28,
    Color color = AppColors.navy,
    FontWeight weight = FontWeight.w600,
  }) {
    return TextStyle(
      fontFamily: 'Caveat',
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: 1.2,
    );
  }

  static TextStyle label({Color color = AppColors.navy}) {
    return TextStyle(
      fontFamily: 'Courier Prime',
      fontSize: 11,
      color: color,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.2,
    );
  }
}
