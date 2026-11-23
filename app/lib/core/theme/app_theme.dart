import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Satu tema untuk seluruh aplikasi: login, register, beranda, dan permainan.
abstract final class AppTheme {
  static final ThemeData dark = _build();

  static ThemeData _build() {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.dark);
    RoundedRectangleBorder shape(double r) =>
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(r));
    OutlineInputBorder ob(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide(color: c, width: w));

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.midnightNavy,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.detectiveGold,
        onPrimary: AppColors.midnightNavy,
        secondary: AppColors.evidenceGreen,
        onSecondary: AppColors.midnightNavy,
        error: AppColors.errorText,
        onError: AppColors.midnightNavy,
        surface: AppColors.panel,
        onSurface: AppColors.mistWhite,
        outline: AppColors.borderStrong,
        outlineVariant: AppColors.border,
      ),
      textTheme: base.textTheme
          .apply(bodyColor: AppColors.mistWhite, displayColor: AppColors.mistWhite),
      dividerColor: AppColors.border,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.midnightNavy,
        foregroundColor: AppColors.mistWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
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
        contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg, vertical: AppSpace.lg),
        border: ob(AppColors.borderStrong),
        enabledBorder: ob(AppColors.borderStrong),
        focusedBorder: ob(AppColors.detectiveGold, 2),
        errorBorder: ob(AppColors.errorText),
        focusedErrorBorder: ob(AppColors.errorText, 2),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.detectiveGold,
          foregroundColor: AppColors.midnightNavy,
          disabledBackgroundColor: AppColors.panelRaised,
          disabledForegroundColor: AppColors.muted,
          minimumSize: const Size(64, 52),
          shape: shape(AppRadius.md),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.mistWhite,
          side: const BorderSide(color: AppColors.borderStrong),
          minimumSize: const Size(64, 52),
          shape: shape(AppRadius.md),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.detectiveGold,
          minimumSize: const Size(48, 48),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.panel,
        selectedColor: AppColors.detectiveGold.withValues(alpha: 0.22),
        side: const BorderSide(color: AppColors.borderStrong),
        labelStyle: const TextStyle(color: AppColors.mistWhite),
        checkmarkColor: AppColors.detectiveGold,
        shape: shape(AppRadius.sm),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? AppColors.detectiveGold : null),
        checkColor: const WidgetStatePropertyAll(AppColors.midnightNavy),
        side: const BorderSide(color: AppColors.borderStrong, width: 2),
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
        backgroundColor: AppColors.panelRaised,
        contentTextStyle: AppText.body,
        shape: shape(AppRadius.md),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.panelRaised,
        surfaceTintColor: Colors.transparent,
        shape: shape(AppRadius.lg),
        titleTextStyle: AppText.title,
        contentTextStyle: AppText.body,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.panel,
        indicatorColor: AppColors.detectiveGold.withValues(alpha: 0.16),
        iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? AppColors.detectiveGold
                : AppColors.muted)),
        labelTextStyle: WidgetStateProperty.resolveWith((s) {
          final sel = s.contains(WidgetState.selected);
          return TextStyle(
            color: sel ? AppColors.detectiveGold : AppColors.muted,
            fontSize: 12,
            fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
          );
        }),
      ),
    );
  }
}
