import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:flutter/material.dart';

/// Dossier surface: quiet contrast, fine rule and a subtle paper-like highlight.
class CaseCard extends StatelessWidget {
  const CaseCard({required this.child, this.locked = false, this.padding, super.key});

  final Widget child;
  final bool locked;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppSpace.md),
      padding: padding ?? const EdgeInsets.all(AppSpace.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: locked
              ? [AppColors.panel.withValues(alpha: .72), AppColors.midnightNavy]
              : [AppColors.panelRaised, AppColors.panel],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: locked ? AppColors.border.withValues(alpha: .75) : AppColors.border),
        boxShadow: const [BoxShadow(color: AppColors.shadow, blurRadius: 12, offset: Offset(0, 5))],
      ),
      child: child,
    );
  }
}
