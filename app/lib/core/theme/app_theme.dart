import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.midnightNavy,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.detectiveGold,
      onPrimary: AppColors.midnightNavy,
      secondary: AppColors.evidenceGreen,
      onSecondary: AppColors.midnightNavy,
      error: AppColors.crimsonRed,
      onError: AppColors.mistWhite,
      surface: AppColors.panel,
      onSurface: AppColors.mistWhite,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.midnightNavy,
      foregroundColor: AppColors.mistWhite,
      surfaceTintColor: Colors.transparent,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.panel,
      indicatorColor: AppColors.detectiveGold.withValues(alpha: 0.16),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          color: selected ? AppColors.detectiveGold : AppColors.muted,
          fontSize: 11,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        );
      }),
    ),
    dividerColor: AppColors.border,
  );
}
