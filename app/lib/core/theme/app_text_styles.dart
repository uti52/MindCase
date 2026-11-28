import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

/// Editorial serif headlines, restrained sans-serif UI and dossier metadata.
abstract final class AppText {
  static const display = TextStyle(
    fontFamily: 'serif', fontSize: 39, fontWeight: FontWeight.w700,
    height: 1.02, letterSpacing: -1.15, color: AppColors.mistWhite,
  );
  static const h1 = TextStyle(
    fontFamily: 'serif', fontSize: 29, fontWeight: FontWeight.w700,
    height: 1.12, letterSpacing: -0.45, color: AppColors.mistWhite,
  );
  static const h2 = TextStyle(
    fontFamily: 'serif', fontSize: 23, fontWeight: FontWeight.w700,
    height: 1.18, color: AppColors.mistWhite,
  );
  static const title = TextStyle(
    fontFamily: 'sans-serif', fontSize: 16, fontWeight: FontWeight.w700,
    height: 1.28, color: AppColors.mistWhite,
  );
  static const body = TextStyle(
    fontFamily: 'sans-serif', fontSize: 14, height: 1.55, color: AppColors.mistWhite,
  );
  static const small = TextStyle(
    fontFamily: 'sans-serif', fontSize: 12.5, height: 1.45, color: AppColors.muted,
  );
  static const caption = TextStyle(
    fontFamily: 'sans-serif', fontSize: 10.5, height: 1.35, color: AppColors.muted,
  );
  static const label = TextStyle(
    fontFamily: 'sans-serif', fontSize: 12, fontWeight: FontWeight.w700,
    letterSpacing: 0.45, color: AppColors.detectiveGold,
  );
  static const mono = TextStyle(
    fontFamily: 'monospace', fontSize: 9.5, fontWeight: FontWeight.w700,
    letterSpacing: 1.25, color: AppColors.goldSoft,
  );
  static const error = TextStyle(fontFamily: 'sans-serif', fontSize: 12.5, color: AppColors.errorText);
}
