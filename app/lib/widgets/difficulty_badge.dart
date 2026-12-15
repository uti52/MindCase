import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/theme/app_spacing.dart';
import 'package:app/data/case_data.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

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
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.sm,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: c.withValues(alpha: .10),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: c.withValues(alpha: .48)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++)
              Padding(
                padding: const EdgeInsets.only(right: 2),
                child: Icon(
                  Icons.circle,
                  size: 6,
                  color: i < level.dots ? c : c.withValues(alpha: .22),
                ),
              ),
            const Gap(AppSpace.xs),
            Text(
              level.label.toUpperCase(),
              style: TextStyle(
                fontSize: 9,
                letterSpacing: .7,
                fontWeight: FontWeight.w800,
                color: c,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
