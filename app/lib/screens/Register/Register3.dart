import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/auth_shell.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class Register3 extends StatelessWidget {
  const Register3({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: false,
      title: 'Akun berhasil dibuat',
      subtitle: 'Selamat datang, detektif ${auth.displayName}.',
      children: [
        const Center(
          child: Icon(Icons.verified_rounded, size: 88, color: AppColors.successText),
        ),
        const Gap(AppSpace.xl),
        const Text('Kasus pertamamu sudah menunggu.', style: AppText.body),
        const Gap(AppSpace.xl),
        PrimaryButton(
          label: 'Mulai bermain',
          icon: Icons.play_arrow_rounded,
          onPressed: () {
            game.name = auth.displayName;
            Navigator.pushNamedAndRemoveUntil(context, AppRouter.home, (_) => false);
          },
        ),
      ],
    );
  }
}
