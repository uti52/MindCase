import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

// Export for existing MindCase widgets
export 'app_spacing.dart';
export 'app_text_styles.dart';
export 'app_typography.dart';

abstract final class AppTheme {
  static OutlineInputBorder inputBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static ButtonStyle get primaryButton {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.orange,
      foregroundColor: AppColors.navy,
      disabledBackgroundColor: AppColors.navySoft,
      disabledForegroundColor: AppColors.textSecondary,
      elevation: 0,

      minimumSize: const Size(0, AppSpacing.buttonHeight),

      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),

      textStyle: AppTypography.inter(weight: FontWeight.w700),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    fontFamily: AppTypography.inter().fontFamily,

    scaffoldBackgroundColor: AppColors.white,

    colorScheme: const ColorScheme.light(
      primary: AppColors.navy,
      onPrimary: AppColors.white,
      secondary: AppColors.orange,
      onSecondary: AppColors.navy,
      surface: AppColors.white,
      onSurface: AppColors.navy,
      error: AppColors.error,
    ),

    // TEXT THEME
    textTheme: TextTheme(
      displayLarge: AppTypography.courier(size: 36),

      displayMedium: AppTypography.courier(size: 32),

      headlineLarge: AppTypography.courier(size: 28),

      headlineMedium: AppTypography.courier(size: 24),

      titleLarge: AppTypography.courier(size: 22),

      titleMedium: AppTypography.inter(size: 16, weight: FontWeight.w600),

      bodyLarge: AppTypography.inter(size: 16),

      bodyMedium: AppTypography.inter(size: 14),

      bodySmall: AppTypography.inter(size: 12),

      labelLarge: AppTypography.inter(size: 14, weight: FontWeight.w700),
    ),

    // APP BAR
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.navy,
      foregroundColor: AppColors.white,

      elevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,

      iconTheme: const IconThemeData(color: AppColors.white),

      titleTextStyle: AppTypography.courier(size: 22, color: AppColors.white),
    ),

    // ELEVATED BUTTON
    elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButton),

    // FILLED BUTTON
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.orange,
        foregroundColor: AppColors.navy,
        minimumSize: const Size(0, 48),

        textStyle: AppTypography.inter(weight: FontWeight.w700),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    // OUTLINED BUTTON
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.navy,
        minimumSize: const Size(0, 48),

        side: const BorderSide(color: AppColors.navy, width: 1),

        textStyle: AppTypography.inter(weight: FontWeight.w600),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    // TEXT BUTTON
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.navy,

        textStyle: AppTypography.inter(weight: FontWeight.w600),
      ),
    ),

    // INPUT FIELD
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

      labelStyle: AppTypography.inter(),

      hintStyle: AppTypography.inter(color: AppColors.textSecondary),

      prefixIconColor: AppColors.navy,
      suffixIconColor: AppColors.navy,

      border: inputBorder(AppColors.border),

      enabledBorder: inputBorder(AppColors.border),

      focusedBorder: inputBorder(AppColors.orange, width: 2),

      errorBorder: inputBorder(AppColors.error),

      focusedErrorBorder: inputBorder(AppColors.error, width: 2),
    ),

    // CARD
    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),

        side: const BorderSide(color: AppColors.border, width: 1),
      ),
    ),

    // CHIP
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.white,
      selectedColor: AppColors.orangeSoft,

      side: const BorderSide(color: AppColors.border),

      labelStyle: AppTypography.inter(size: 12),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),

    // DIVIDER
    dividerTheme: const DividerThemeData(
      color: AppColors.divider,
      thickness: 1,
      space: 24,
    ),

    // BOTTOM NAVIGATION
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.navy,
      selectedItemColor: AppColors.orange,
      unselectedItemColor: AppColors.white,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
      elevation: 0,
    ),

    // TAB BAR
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.orange,
      unselectedLabelColor: AppColors.navy,
      indicatorColor: AppColors.orange,
      dividerColor: Colors.transparent,

      labelStyle: AppTypography.inter(weight: FontWeight.w600),
    ),

    // DIALOG
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    // ICON
    iconTheme: const IconThemeData(color: AppColors.navy),

    // LOADING INDICATOR
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.orange,
    ),

    // SNACKBAR
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.navy,
      behavior: SnackBarBehavior.floating,

      contentTextStyle: AppTypography.inter(color: AppColors.white),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );

  static final ThemeData dark = light;
}
