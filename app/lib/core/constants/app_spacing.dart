import 'package:flutter/widgets.dart';

/// Skala jarak 4 px. Semua padding, margin, dan gap harus memakai nilai ini.
abstract final class AppSpace {
  static const double xs = 4, sm = 8, md = 12, lg = 16, xl = 24, xxl = 32, xxxl = 48;
}

abstract final class AppRadius {
  static const double sm = 8, md = 14, lg = 20;
}

/// Jarak vertikal berdasarkan skala. Contoh: const Gap(AppSpace.lg).
class Gap extends SizedBox {
  const Gap(double size, {super.key}) : super(height: size, width: size);
}
