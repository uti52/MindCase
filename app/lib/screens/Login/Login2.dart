import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/auth_shell.dart';

class Login2 extends StatelessWidget {
  const Login2({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: false,
      title: 'Uncover the truth.',
      subtitle:
          'Setiap bukti menyimpan cerita. '
          'Siapkah kamu mengungkap misterinya?',
      children: [
        Container(
          height: 170,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: 14,
                left: 14,
                child: Text(
                  'CONFIDENTIAL',
                  style: AppText.inter(size: 10, color: AppColors.white),
                ),
              ),
              const Icon(
                    Icons.manage_search_rounded,
                    size: 100,
                    color: AppColors.orange,
                  )
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .scale(
                    begin: const Offset(.8, .8),
                    end: const Offset(1, 1),
                    duration: 500.ms,
                  ),
              Positioned(
                bottom: 14,
                child: Text(
                  'INVESTIGATION FILE',
                  style: AppText.inter(size: 11, color: AppColors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: AppColors.navy,
            minimumSize: const Size(0, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.login3);
          },
          child: Text('Masuk', style: AppText.inter(weight: FontWeight.w700)),
        ).animate(delay: 150.ms).fadeIn().slideY(begin: .08, end: 0),
        const SizedBox(height: 12),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.navy,
            minimumSize: const Size(0, 50),
            side: const BorderSide(color: AppColors.navy),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.register);
          },
          child: const Text('Buat Akun'),
        ).animate(delay: 250.ms).fadeIn().slideY(begin: .08, end: 0),
      ],
    );
  }
}
