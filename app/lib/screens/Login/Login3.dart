
import 'package:flutter/material.dart';
import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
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

    final result = await auth.login(
      email.text,
      password.text,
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
        AppRouter.home,
        (_) => false,
      );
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
      title: 'Welcome back.',
      subtitle: 'Masuk untuk melanjutkan investigasimu.',
      children: [
        CustomTextField(
          controller: email,
          label: 'Alamat email',
          hint: 'nama@email.com',
          keyboardType: TextInputType.emailAddress,
          errorText: errors['email'],
        ),

        const SizedBox(height: 20),

        CustomTextField(
          controller: password,
          label: 'Kata sandi',
          hint: 'Masukkan kata sandi',
          obscure: true,
          errorText: errors['password'],
          onSubmitted: (_) => submit(),
        ),

        if (errors['general'] != null) ...[
          const SizedBox(height: 12),
          Text(
            errors['general']!,
            style: const TextStyle(color: Colors.red),
          ),
        ],

        const SizedBox(height: 26),

        FilledButton(
          onPressed: loading ? null : submit,
          child: loading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Text(
                  'Masuk',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
        ),

        const SizedBox(height: 20),

        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Belum punya akun?',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            TextButton(
              onPressed: loading
                  ? null
                  : () {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRouter.register,
                      );
                    },
              child: const Text('Daftar sekarang'),
            ),
          ],
        ),
      ],
    );
  }
}
