import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/app_typography.dart';
import '../core/theme/app_motion.dart';

import 'animations/animated_press.dart';

class CaseCard extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final String? label;
  final IconData? icon;

  final Widget? child;
  final EdgeInsetsGeometry padding;

  final VoidCallback? onTap;
  final int index;
  final bool specialTitle;

  const CaseCard({
    super.key,
    this.title,
    this.subtitle,
    this.label,
    this.icon,
    this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.index = 0,
    this.specialTitle = false,
  });

  Widget buildContent() {
    // Support for original MindCase cards
    if (child != null) {
      return child!;
    }

    // Support for redesigned MindCase cards
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(
          width: 52,
          height: 52,

          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(
            icon ?? Icons.folder_open_outlined,
            color: AppColors.orange,
            size: 26,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              if (label != null) ...[
                Text(label!.toUpperCase(), style: AppTypography.label()),

                const SizedBox(height: 8),
              ],

              if (title != null)
                Text(
                  title!,

                  style: specialTitle
                      ? AppTypography.specialElite(size: 20)
                      : AppTypography.courier(size: 20),
                ),

              if (subtitle != null) ...[
                const SizedBox(height: 6),

                Text(
                  subtitle!,

                  style: AppTypography.inter(
                    size: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),

        if (onTap != null)
          const Icon(Icons.chevron_right_rounded, color: AppColors.orange),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      padding: padding,

      decoration: BoxDecoration(
        color: child != null ? AppColors.panel : AppColors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: AppColors.border, width: 1),
      ),

      child: buildContent(),
    );

    return AppMotion.staggered(
      onTap != null ? AnimatedPress(onTap: onTap, child: card) : card,

      index,
    );
  }
}
