import 'package:flutter/material.dart';

abstract final class AppColors {
  // MAIN COLOR PALETTE
  static const Color navy = Color(0xFF1F2A44);
  static const Color white = Color(0xFFFFFFFF);
  static const Color orange = Color(0xFFFF6A13);

  // SEMANTIC COLORS
  static const Color primary = navy;
  static const Color secondary = orange;
  static const Color accent = orange;

  static const Color background = white;
  static const Color surface = white;

  static const Color textPrimary = navy;
  static const Color textSecondary = Color(0xFF697184);

  // NEUTRAL COLORS
  static const Color border = Color(0xFFD2D4DA);
  static const Color divider = Color(0xFFE9EAED);
  static const Color muted = Color(0xFFBFC6D2);

  // DERIVED COLORS
  static const Color navySoft = Color(0xFFE9EBEF);
  static const Color orangeSoft = Color(0xFFFFE7D9);

  // LEGACY COLOR COMPATIBILITY
  static const Color peach = navySoft;
  static const Color black = navy;
  static const Color dark = navy;
  static const Color amber = orange;
  static const Color card = white;

  static const Color midnightNavy = navy;
  static const Color slateBlue = Color(0xFF293650);

  static const Color panel = Color(0xFF26324C);
  static const Color panelRaised = Color(0xFF303E5B);
  static const Color panelHighlight = Color(0xFF3C4964);

  static const Color detectiveGold = orange;
  static const Color goldSoft = Color(0xFFFFC5A2);

  static const Color mistWhite = white;
  static const Color borderStrong = Color(0xFF8A95A8);

  static const Color crimsonRed = orange;
  static const Color stringRed = orange;

  // STATUS COLORS
  static const Color error = Color(0xFFB3261E);
  static const Color errorText = Color(0xFFFFB4AB);

  static const Color success = navy;
  static const Color successText = white;
  static const Color evidenceGreen = orange;

  // DOCUMENT AND EVIDENCE BOARD
  static const Color paper = white;
  static const Color paperLight = navySoft;
  static const Color ink = navy;

  static const Color heroTop = Color(0xFF303E5B);
  static const Color heroBottom = navy;

  static const Color shadow = Color(0x331F2A44);
  static const Color boardShadow = Color(0x441F2A44);
  static const Color boardDot = Color(0x20FFFFFF);

  static const Color rust = orange;
  static const Color parchmentLine = Color(0xFFD2D4DA);

  // DIMENSIONS
  static const double radius = 16;
  static const double inputRadius = 10;
  static const double spacing = 16;
  static const double pagePadding = 24;
}
