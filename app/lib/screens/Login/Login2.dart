
import 'package:flutter/material.dart';
import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/auth_shell.dart';

class Login2 extends StatelessWidget {
  const Login2({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: false,
      title: 'Uncover the truth.',
      subtitle:
          'Setiap bukti menyimpan cerita. Siapkah kamu mengungkap misterinya?',
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Center(
            child: Icon(
              Icons.manage_search_rounded,
              size: 100,
              color: AppColors.amber,
            ),
          ),
        ),

        const SizedBox(height: 24),

        FilledButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.login3);
          },
          child: const Text('Masuk'),
        ),

        const SizedBox(height: 12),

        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.orange,
            minimumSize: const Size(double.infinity, 54),
            side: const BorderSide(color: AppColors.orange),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.register);
          },
          child: const Text('Buat Akun'),
        ),
      ],
    );
  }
}
