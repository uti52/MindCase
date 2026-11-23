import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

/// Skala tipografi: 40 / 24 / 18 / 16 / 14 / 13.
abstract final class AppText {
  static const display = TextStyle(
      fontSize: 40, fontWeight: FontWeight.w800, height: 1.1, color: AppColors.mistWhite);
  static const h1 = TextStyle(
      fontSize: 24, fontWeight: FontWeight.w800, height: 1.2, color: AppColors.mistWhite);
  static const title = TextStyle(
      fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: AppColors.mistWhite);
  static const body = TextStyle(fontSize: 16, height: 1.45, color: AppColors.mistWhite);
  static const small = TextStyle(fontSize: 14, height: 1.4, color: AppColors.muted);
  static const caption = TextStyle(fontSize: 13, height: 1.3, color: AppColors.muted);
  static const label = TextStyle(
      fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.detectiveGold);
  static const error = TextStyle(fontSize: 14, color: AppColors.errorText);
}
