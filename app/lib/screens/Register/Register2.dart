import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/auth_service.dart';
import '../../widgets/auth_shell.dart';

class Register2 extends StatelessWidget {
  const Register2({super.key});

  @override
  Widget build(BuildContext context) {
    final registered = auth.loggedIn;

    return AuthShell(
      showBack: false,
      title: registered ? 'Identity confirmed.' : 'Registration required.',
      subtitle: registered
          ? 'Identitas detektifmu berhasil dibuat.'
          : 'Silakan mendaftar terlebih dahulu.',
      children: [
        Center(
          child:
              Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      color: AppColors.navy,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.orange, width: 2),
                    ),
                    child: Icon(
                      registered
                          ? Icons.verified_user_outlined
                          : Icons.person_add_alt_1_outlined,
                      color: AppColors.orange,
                      size: 58,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 350.ms)
                  .scale(
                    begin: const Offset(.65, .65),
                    end: const Offset(1, 1),
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),
        ),

        const SizedBox(height: 24),

        Text(
          registered
              ? 'Selamat datang, ${auth.displayName}!'
              : 'Buat identitas detektifmu.',
          textAlign: TextAlign.center,
          style: AppText.special(size: 23),
        ),

        const SizedBox(height: 12),

        Text(
          registered
              ? 'Akunmu telah tercatat dalam sistem MindCase.'
              : 'Akun diperlukan untuk memulai investigasi.',
          textAlign: TextAlign.center,
          style: AppText.inter(color: AppColors.textSecondary),
        ),

        const SizedBox(height: 28),

        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: AppColors.navy,
            minimumSize: const Size(0, 50),
          ),
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              registered ? AppRouter.register3 : AppRouter.register,
            );
          },
          child: Text(
            registered ? 'Lanjutkan' : 'Daftar',
            style: AppText.inter(weight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
