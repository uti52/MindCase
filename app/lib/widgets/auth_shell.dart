import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/app_typography.dart';
import '../core/theme/app_motion.dart';

import 'animations/fingerprint_scan.dart';

class AuthShell extends StatelessWidget {
  final String title;
  final String? subtitle;

  final Widget? child;
  final List<Widget>? children;

  final bool showBack;

  const AuthShell({
    super.key,
    required this.title,
    this.subtitle,
    this.child,
    this.children,
    this.showBack = true,
  }) : assert(
         (child == null) != (children == null),
         'Gunakan child atau children, bukan keduanya.',
       );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,

      appBar: showBack
          ? AppBar(
              backgroundColor: AppColors.navy,
              foregroundColor: AppColors.white,
              elevation: 0,
            )
          : null,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),

              child: Column(
                children: [
                  const FingerprintScan(size: 88),

                  const SizedBox(height: 20),

                  Text(
                    'MINDCASE',

                    textAlign: TextAlign.center,

                    style: AppTypography.specialElite(
                      size: 36,
                      color: AppColors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'EVERY CLUE HAS A STORY.',

                    textAlign: TextAlign.center,

                    style: AppTypography.inter(
                      size: 11,
                      color: AppColors.white,
                    ),
                  ),

                  const SizedBox(height: 28),

                  AppMotion.fadeUp(
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),

                      decoration: BoxDecoration(
                        color: AppColors.white,

                        borderRadius: BorderRadius.circular(16),

                        border: Border.all(color: AppColors.border, width: 1),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,

                        children: [
                          Align(
                            alignment: Alignment.centerLeft,

                            child: Container(
                              width: 44,
                              height: 4,

                              decoration: BoxDecoration(
                                color: AppColors.orange,

                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            title,

                            style: AppTypography.specialElite(size: 28),
                          ),

                          if (subtitle != null) ...[
                            const SizedBox(height: 10),

                            Text(
                              subtitle!,

                              style: AppTypography.inter(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],

                          const SizedBox(height: 24),

                          if (child != null) child!,

                          if (children != null) ...children!,
                        ],
                      ),
                    ),

                    delay: 120,
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'MINDCASE • INVESTIGATION SYSTEM',

                    textAlign: TextAlign.center,

                    style: AppTypography.inter(
                      size: 10,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
