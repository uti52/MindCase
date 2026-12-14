
import 'package:flutter/material.dart';
import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
import '../../services/auth_service.dart';
import '../../widgets/auth_shell.dart';

class Register3 extends StatelessWidget {
  const Register3({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: false,
      title: 'You are in!',
      subtitle: 'Selamat datang, ${auth.displayName}.',
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          color: AppColors.orange,
          size: 100,
        ),

        const SizedBox(height: 24),

        const Text(
          'Akun berhasil dibuat. Kasus pertamamu sudah menunggu.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.black,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 24),

        FilledButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRouter.home,
              (_) => false,
            );
          },
          child: const Text('Mulai Investigasi'),
        ),
      ],
    );
  }
}
