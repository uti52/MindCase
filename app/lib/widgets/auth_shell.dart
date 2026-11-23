import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Kerangka semua layar login dan register: merek, judul, lalu isi.
class AuthShell extends StatelessWidget {
  const AuthShell({
    required this.title,
    required this.children,
    this.subtitle,
    this.showBack = true,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showBack ? AppBar() : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(AppSpace.xl),
              children: [
                Row(children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.detectiveGold, width: 2),
                    ),
                    child: const Icon(Icons.manage_search_rounded,
                        color: AppColors.detectiveGold),
                  ),
                  const Gap(AppSpace.md),
                  const Text('MindCase', style: AppText.title),
                ]),
                const Gap(AppSpace.xl),
                Semantics(header: true, child: Text(title, style: AppText.h1)),
                if (subtitle != null) ...[
                  const Gap(AppSpace.sm),
                  Text(subtitle!, style: AppText.small),
                ],
                const Gap(AppSpace.xl),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
