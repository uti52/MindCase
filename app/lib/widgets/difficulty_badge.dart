import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/data/case_data.dart';
import 'package:flutter/material.dart';

/// Warna per tingkat. Selalu dipasangkan dengan teks dan titik, jadi warna
/// bukan satu-satunya penanda.
Color levelColor(Difficulty d) => switch (d) {
      Difficulty.mudah => AppColors.successText,
      Difficulty.sedang => AppColors.detectiveGold,
      Difficulty.susah => AppColors.errorText,
    };

class DifficultyBadge extends StatelessWidget {
  const DifficultyBadge(this.level, {super.key});
  final Difficulty level;

  @override
  Widget build(BuildContext context) {
    final c = levelColor(level);
    return Semantics(
      label: 'Tingkat ${level.label}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: AppSpace.xs),
        decoration: BoxDecoration(
          color: c.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: c.withValues(alpha: 0.6)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < 3; i++)
            Padding(
              padding: const EdgeInsets.only(right: 2),
              child: Icon(Icons.circle, size: 8, color: i < level.dots ? c : c.withValues(alpha: 0.3)),
            ),
          const Gap(AppSpace.xs),
          Text(level.label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: c)),
        ]),
      ),
    );
  }
}
