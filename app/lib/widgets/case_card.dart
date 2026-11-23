import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:flutter/material.dart';

/// Kartu konten. [locked] = kartu transparan untuk hal yang belum terbuka.
class CaseCard extends StatelessWidget {
  const CaseCard({required this.child, this.locked = false, super.key});

  final Widget child;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppSpace.md),
      padding: const EdgeInsets.all(AppSpace.lg),
      decoration: BoxDecoration(
        color: locked ? Colors.transparent : AppColors.panelRaised,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: locked ? AppColors.borderStrong : AppColors.border),
      ),
      child: child,
    );
  }
}
