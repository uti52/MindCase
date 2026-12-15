import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_typography.dart';

class CaseClosedStamp extends StatelessWidget {
  final bool solved;

  const CaseClosedStamp({super.key, required this.solved});

  @override
  Widget build(BuildContext context) {
    final stamp = Transform.rotate(
      angle: -0.08,

      child: Container(
        padding: const EdgeInsets.all(5),

        decoration: BoxDecoration(
          color: AppColors.white,

          border: Border.all(color: AppColors.orange, width: 3),

          borderRadius: BorderRadius.circular(6),
        ),

        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),

          decoration: BoxDecoration(
            border: Border.all(color: AppColors.orange, width: 1),

            borderRadius: BorderRadius.circular(3),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Icon(
                solved ? Icons.verified_outlined : Icons.search_off_outlined,

                size: 36,
                color: AppColors.orange,
              ),

              const SizedBox(height: 12),

              Text(
                solved ? 'CASE CLOSED' : 'CASE UNSOLVED',

                textAlign: TextAlign.center,

                style: AppTypography.specialElite(
                  size: 28,
                  color: AppColors.navy,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                solved ? 'INVESTIGATION COMPLETE' : 'REVIEW YOUR EVIDENCE',

                textAlign: TextAlign.center,

                style: AppTypography.inter(
                  size: 10,
                  color: AppColors.navy,
                  weight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (MediaQuery.of(context).disableAnimations) {
      return stamp;
    }

    return stamp
        .animate(delay: 350.ms)
        .fadeIn(duration: 200.ms)
        .scale(
          begin: const Offset(1.5, 1.5),
          end: const Offset(1, 1),
          duration: 500.ms,
          curve: Curves.easeOutBack,
        );
  }
}
