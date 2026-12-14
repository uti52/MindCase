
import 'package:flutter/material.dart';
import '../../core/router/app_router.dart';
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
        AppRouter.register3,
        (_) => false,
      );
    }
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
        CustomTextField(
          controller: name,
          label: 'Nama detektif',
          hint: 'Nama lengkap',
          errorText: errors['name'],
        ),

        const SizedBox(height: 18),

        CustomTextField(
          controller: email,
          label: 'Alamat email',
          hint: 'nama@email.com',
          keyboardType: TextInputType.emailAddress,
          errorText: errors['email'],
        ),

        const SizedBox(height: 18),

        CustomTextField(
          controller: password,
          label: 'Kata sandi',
          hint: 'Minimal 8 karakter',
          obscure: true,
          errorText: errors['password'],
        ),

        const SizedBox(height: 18),

        CustomTextField(
          controller: confirm,
          label: 'Konfirmasi kata sandi',
          hint: 'Ulangi kata sandi',
          obscure: true,
          errorText: errors['confirm'],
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
          onPressed: loading ? null : register,
          child: loading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Text('Buat Akun'),
        ),

        const SizedBox(height: 14),

        TextButton(
          onPressed: loading
              ? null
              : () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRouter.login3,
                  );
                },
          child: const Text('Sudah punya akun? Masuk'),
        ),
      ],
    );
  }
}
