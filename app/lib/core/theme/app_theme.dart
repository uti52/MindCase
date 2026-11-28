import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final ThemeData dark = _build();

  static ThemeData _build() {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.dark);
    RoundedRectangleBorder shape(double r) => RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(r),
    );
    OutlineInputBorder ob(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: c, width: w),
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.midnightNavy,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.detectiveGold,
        onPrimary: AppColors.ink,
        secondary: AppColors.rust,
        onSecondary: AppColors.mistWhite,
        error: AppColors.errorText,
        onError: AppColors.ink,
        surface: AppColors.panel,
        onSurface: AppColors.mistWhite,
        outline: AppColors.borderStrong,
        outlineVariant: AppColors.border,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: 'sans-serif',
        bodyColor: AppColors.mistWhite,
        displayColor: AppColors.mistWhite,
      ),
      dividerColor: AppColors.border,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.midnightNavy,
        foregroundColor: AppColors.mistWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppText.title,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.panel,
        labelStyle: AppText.small,
        floatingLabelStyle: AppText.label,
        hintStyle: AppText.small,
        errorStyle: AppText.error,
        helperStyle: AppText.caption,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: ob(AppColors.border),
        enabledBorder: ob(AppColors.border),
        focusedBorder: ob(AppColors.detectiveGold, 1.5),
        errorBorder: ob(AppColors.errorText),
        focusedErrorBorder: ob(AppColors.errorText, 1.5),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.detectiveGold,
          foregroundColor: AppColors.ink,
          disabledBackgroundColor: AppColors.panelRaised,
          disabledForegroundColor: AppColors.muted,
          minimumSize: const Size(64, 50),
          shape: shape(12),
          elevation: 0,
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, letterSpacing: .2),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.mistWhite,
          side: const BorderSide(color: AppColors.borderStrong),
          minimumSize: const Size(64, 50),
          shape: shape(12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.goldSoft, minimumSize: const Size(44, 44)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.panel,
        selectedColor: AppColors.detectiveGold.withValues(alpha: .18),
        side: const BorderSide(color: AppColors.border),
        labelStyle: const TextStyle(color: AppColors.mistWhite, fontSize: 12, fontWeight: FontWeight.w600),
        checkmarkColor: AppColors.detectiveGold,
        shape: shape(10),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? AppColors.detectiveGold : null),
        checkColor: const WidgetStatePropertyAll(AppColors.ink),
        side: const BorderSide(color: AppColors.borderStrong, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      listTileTheme: const ListTileThemeData(
        textColor: AppColors.mistWhite,
        iconColor: AppColors.muted,
        selectedColor: AppColors.detectiveGold,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.detectiveGold,
        linearTrackColor: AppColors.panel,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.panelHighlight,
        contentTextStyle: AppText.body,
        shape: shape(12),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.panelRaised,
        surfaceTintColor: Colors.transparent,
        shape: shape(18),
        titleTextStyle: AppText.title,
        contentTextStyle: AppText.body,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.panel,
        indicatorColor: AppColors.detectiveGold.withValues(alpha: .13),
        iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
          color: s.contains(WidgetState.selected) ? AppColors.detectiveGold : AppColors.muted,
        )),
        labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(
          color: s.contains(WidgetState.selected) ? AppColors.detectiveGold : AppColors.muted,
          fontSize: 11,
          fontWeight: s.contains(WidgetState.selected) ? FontWeight.w800 : FontWeight.w500,
        )),
      ),
    );
  }
}
