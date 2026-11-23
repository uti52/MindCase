import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/widgets/auth_shell.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();
  Map<String, String> _err = {};

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _next() {
    final err = auth.startRegister(_email.text, _pass.text, _confirm.text);
    setState(() => _err = err);
    if (err.isEmpty) Navigator.pushNamed(context, AppRouter.register2);
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Buat akunmu',
      subtitle: 'Langkah 1 dari 2: isi data akun.',
      children: [
        CustomTextField(
          controller: _email,
          label: 'Email',
          hint: 'nama@email.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          errorText: _err['email'],
        ),
        const Gap(AppSpace.lg),
        CustomTextField(
          controller: _pass,
          label: 'Kata sandi',
          obscure: true,
          textInputAction: TextInputAction.next,
          errorText: _err['password'],
        ),
        const Gap(AppSpace.xs),
        const Text('Minimal 8 karakter.', style: AppText.caption),
        const Gap(AppSpace.lg),
        CustomTextField(
          controller: _confirm,
          label: 'Ulangi kata sandi',
          obscure: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _next(),
          errorText: _err['confirm'],
        ),
        const Gap(AppSpace.xl),
        PrimaryButton(label: 'Lanjut', onPressed: _next),
        const Gap(AppSpace.lg),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Sudah punya akun?', style: AppText.small),
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, AppRouter.login3),
            child: const Text('Masuk'),
          ),
        ]),
      ],
    );
  }
}
