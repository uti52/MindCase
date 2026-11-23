import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/auth_shell.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class Login3 extends StatefulWidget {
  const Login3({super.key});

  @override
  State<Login3> createState() => _Login3State();
}

class _Login3State extends State<Login3> {
  late final _email = TextEditingController(text: auth.rememberedEmail ?? '');
  final _pass = TextEditingController();
  late bool _remember = auth.rememberedEmail != null;
  Map<String, String> _err = {};

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _submit() {
    final err = auth.login(_email.text, _pass.text, remember: _remember);
    setState(() => _err = err);
    if (err.isEmpty) {
      game.name = auth.displayName;
      Navigator.pushNamedAndRemoveUntil(context, AppRouter.home, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Masuk ke akunmu',
      subtitle: 'Lanjutkan penyelidikanmu.',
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
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
          autofillHints: const [AutofillHints.password],
          errorText: _err['password'],
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('Ingat email saya', style: AppText.body),
          value: _remember,
          onChanged: (v) => setState(() => _remember = v ?? false),
        ),
        const Gap(AppSpace.sm),
        PrimaryButton(label: 'Masuk', icon: Icons.login_rounded, onPressed: _submit),
        const Gap(AppSpace.lg),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Belum punya akun?', style: AppText.small),
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, AppRouter.register),
            child: const Text('Daftar'),
          ),
        ]),
      ],
    );
  }
}
