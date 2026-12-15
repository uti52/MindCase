import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/auth_service.dart';
import '../../state/game_state.dart';
import '../../widgets/auth_shell.dart';
import '../../widgets/custom_text_field.dart';

class Login3 extends StatefulWidget {
  const Login3({super.key});

  @override
  State<Login3> createState() => _Login3State();
}

class _Login3State extends State<Login3> {
  final email = TextEditingController();
  final password = TextEditingController();

  bool loading = false;
  Map<String, String> errors = {};

  Future<void> submit() async {
    if (loading) return;

    setState(() {
      loading = true;
      errors = {};
    });

    final result = await auth.login(email.text, password.text);

    if (!mounted) return;

    setState(() {
      loading = false;
      errors = result;
    });

    if (result.isEmpty) {
      game.name = auth.displayName;

      Navigator.pushNamedAndRemoveUntil(context, AppRouter.home, (_) => false);
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Welcome back, Detective.',
      subtitle: 'Masuk untuk melanjutkan investigasimu.',
      children: [
        CustomTextField(
          controller: email,
          label: 'Alamat email',
          hint: 'nama@email.com',
          keyboardType: TextInputType.emailAddress,
          errorText: errors['email'],
        ).animate(delay: 100.ms).fadeIn().slideY(begin: .05, end: 0),

        const SizedBox(height: 16),

        CustomTextField(
          controller: password,
          label: 'Kata sandi',
          hint: 'Masukkan kata sandi',
          obscure: true,
          errorText: errors['password'],
          onSubmitted: (_) => submit(),
        ).animate(delay: 180.ms).fadeIn().slideY(begin: .05, end: 0),

        if (errors['general'] != null) ...[
          const SizedBox(height: 12),
          Text(
            errors['general']!,
            style: AppText.inter(size: 12, color: AppColors.error),
          ),
        ],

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
          onPressed: loading ? null : submit,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: loading
                ? const SizedBox(
                    key: ValueKey('loading'),
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: AppColors.navy,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    'Masuk',
                    key: const ValueKey('login'),
                    style: AppText.inter(weight: FontWeight.w700),
                  ),
          ),
        ).animate(delay: 260.ms).fadeIn().slideY(begin: .05, end: 0),

        const SizedBox(height: 16),

        TextButton(
          onPressed: loading
              ? null
              : () {
                  Navigator.pushReplacementNamed(context, AppRouter.register);
                },
          child: Text(
            'Belum punya akun? Daftar sekarang',
            textAlign: TextAlign.center,
            style: AppText.inter(size: 12, weight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
