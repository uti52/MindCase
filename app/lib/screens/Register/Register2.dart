
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../services/auth_service.dart';
import '../../widgets/auth_shell.dart';

class Register2 extends StatelessWidget {
  const Register2({super.key});

  @override
  Widget build(BuildContext context) {
    final bool registered = auth.loggedIn;

    return AuthShell(
      showBack: false,
      title: registered
          ? 'Account created.'
          : 'Registrasi diperlukan',
      subtitle: registered
          ? 'Akunmu berhasil dibuat dan tersimpan.'
          : 'Silakan selesaikan pendaftaran akun terlebih dahulu.',
      children: [
        Center(
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.peach,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(
              registered
                  ? Icons.check_circle_outline_rounded
                  : Icons.person_add_alt_1_rounded,
              size: 58,
              color: AppColors.orange,
            ),
          ),
        ),

        const SizedBox(height: 24),

        Text(
          registered
              ? 'Selamat datang, ${auth.displayName}!'
              : 'Buat akun untuk mulai bermain.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          registered
              ? auth.current ?? ''
              : 'Masukkan nama, email, dan kata sandimu.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 30),

        FilledButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              registered
                  ? AppRouter.register3
                  : AppRouter.register,
              (_) => false,
            );
          },
          child: Text(
            registered ? 'Lanjutkan' : 'Buat Akun',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
