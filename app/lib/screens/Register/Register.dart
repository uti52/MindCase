import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/auth_service.dart';
import '../../state/game_state.dart';
import '../../widgets/auth_shell.dart';
import '../../widgets/custom_text_field.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  bool loading = false;
  Map<String, String> errors = {};

  Future<void> register() async {
    if (loading) return;

    setState(() {
      loading = true;
      errors = {};
    });

    final result = await auth.register(
      name.text,
      email.text,
      password.text,
      confirm.text,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
      errors = result;
    });

    if (result.isEmpty) {
      game.name = auth.displayName;

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouter.register2,
        (_) => false,
      );
    }
  }

  Widget animatedField(Widget child, int index) {
    return child
        .animate(delay: Duration(milliseconds: index * 90))
        .fadeIn(duration: 350.ms)
        .slideY(begin: .05, end: 0, duration: 350.ms);
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Join the case.',
      subtitle: 'Mulai perjalananmu sebagai detektif.',
      children: [
        animatedField(
          CustomTextField(
            controller: name,
            label: 'Nama detektif',
            hint: 'Nama lengkap',
            errorText: errors['name'],
          ),
          0,
        ),

        const SizedBox(height: 16),

        animatedField(
          CustomTextField(
            controller: email,
            label: 'Alamat email',
            hint: 'nama@email.com',
            keyboardType: TextInputType.emailAddress,
            errorText: errors['email'],
          ),
          1,
        ),

        const SizedBox(height: 16),

        animatedField(
          CustomTextField(
            controller: password,
            label: 'Kata sandi',
            hint: 'Minimal 8 karakter',
            obscure: true,
            errorText: errors['password'],
          ),
          2,
        ),

        const SizedBox(height: 16),

        animatedField(
          CustomTextField(
            controller: confirm,
            label: 'Konfirmasi kata sandi',
            hint: 'Ulangi kata sandi',
            obscure: true,
            errorText: errors['confirm'],
          ),
          3,
        ),

        if (errors['general'] != null) ...[
          const SizedBox(height: 12),
          Text(
            errors['general']!,
            style: AppText.inter(size: 12, color: AppColors.error),
          ),
        ],

        const SizedBox(height: 24),

        animatedField(
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: AppColors.navy,
              minimumSize: const Size(0, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: loading ? null : register,
            child: loading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: AppColors.navy,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    'Buat Akun',
                    style: AppText.inter(weight: FontWeight.w700),
                  ),
          ),
          4,
        ),

        const SizedBox(height: 14),

        TextButton(
          onPressed: loading
              ? null
              : () {
                  Navigator.pushReplacementNamed(context, AppRouter.login3);
                },
          child: Text(
            'Sudah punya akun? Masuk',
            style: AppText.inter(size: 12, weight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
