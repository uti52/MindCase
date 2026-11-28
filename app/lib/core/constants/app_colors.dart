import 'package:flutter/material.dart';

/// Satu-satunya sumber warna aplikasi. Jangan tulis Color(0x...) di layar.
abstract final class AppColors {
  static const midnightNavy = Color(0xFF101D30);
  static const slateBlue = Color(0xFF243A54);
  static const detectiveGold = Color(0xFFD6AE68);
  static const mistWhite = Color(0xFFE7E9ED);
  static const panel = Color(0xFF17263A);
  static const panelRaised = Color(0xFF1C2D43);
  static const border = Color(0xFF304156); // pemisah dekoratif
  static const muted = Color(0xFF91A0B2);

  // Dipakai untuk isian atau ikon besar. Kontras ke latar hanya 2,5–3:1,
  // jadi JANGAN dipakai untuk teks.
  static const crimsonRed = Color(0xFFA94A4A);
  static const evidenceGreen = Color(0xFF4D967B);

  // Tambahan hasil audit
  static const borderStrong = Color(0xFF6F86A4); // batas input, kontras >= 3:1
  static const errorText = Color(0xFFE58A8A); // teks galat, kontras 5,5:1
  static const successText = Color(0xFF7FD1B0); // teks sukses, kontras 9:1
  static const stringRed = Color(0xFFE5645F); // tali merah di papan bukti (dekoratif)
}