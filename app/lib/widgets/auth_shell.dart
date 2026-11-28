import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/widgets/noir_artwork.dart';
import 'package:flutter/material.dart';

/// Shared editorial masthead for welcome, sign-in and registration screens.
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
      appBar: showBack ? AppBar(leading: const BackButton()) : null,
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [Color(0xFF1B2521), AppColors.midnightNavy], stops: [0, .46])),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSpace.xl, AppSpace.lg, AppSpace.xl, AppSpace.xxxl),
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 224,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                          colors: [Color(0xFF3C4940), Color(0xFF202B26), Color(0xFF141C19)]),
                        border: Border.all(color: AppColors.detectiveGold.withValues(alpha: .36)),
                      ),
                      child: Stack(children: [
                        const Positioned(right: -12, bottom: -8, width: 205, height: 220, child: NoirArtwork(opacity: .9)),
                        Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
                          begin: Alignment.centerLeft, end: Alignment.centerRight,
                          colors: [AppColors.heroBottom.withValues(alpha: .02), AppColors.heroBottom.withValues(alpha: .28), Colors.transparent],
                        )))),
                        Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.detectiveGold, borderRadius: BorderRadius.circular(9)),
                              child: const Icon(Icons.fingerprint_rounded, color: AppColors.ink, size: 22)),
                            const SizedBox(width: 9),
                            Text('MINDCASE', style: AppText.title.copyWith(letterSpacing: 2, fontSize: 14)),
                            const Spacer(),
                            Text('EST. 2026', style: AppText.mono.copyWith(fontSize: 7.5)),
                          ]),
                          const Spacer(),
                          Text('THE TRUTH IS', style: AppText.mono.copyWith(color: AppColors.goldSoft, fontSize: 8)),
                          const SizedBox(height: 4),
                          Text('IN THE\nDETAILS.', style: AppText.display.copyWith(fontSize: 36, height: .98)),
                          const SizedBox(height: 9),
                          Container(width: 43, height: 2, color: AppColors.rust),
                        ])),
                        Positioned(right: 14, top: 15, child: Transform.rotate(angle: .1, child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                          decoration: BoxDecoration(border: Border.all(color: AppColors.stringRed.withValues(alpha: .8)), borderRadius: BorderRadius.circular(4)),
                          child: Text('CONFIDENTIAL', style: AppText.mono.copyWith(color: AppColors.errorText, fontSize: 7)),
                        ))),
                      ]),
                    ),
                  ),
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
      ),
    );
  }
}
