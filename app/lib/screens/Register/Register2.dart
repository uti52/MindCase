import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/widgets/auth_shell.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/feedback.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Register2 extends StatefulWidget {
  const Register2({super.key});

  @override
  State<Register2> createState() => _Register2State();
}

class _Register2State extends State<Register2> {
  final _code = TextEditingController();
  String? _err;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _verify() {
    if (auth.verify(_code.text)) {
      Navigator.pushReplacementNamed(context, AppRouter.register3);
    } else {
      setState(() => _err = auth.pendingEmail == null
          ? 'Sesi pendaftaran berakhir. Kembali dan ulangi pendaftaran.'
          : 'Kode tidak cocok. Periksa lagi atau kirim ulang kode.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Verifikasi email',
      subtitle: 'Langkah 2 dari 2. Kami mengirim kode 6 digit ke ${auth.pendingEmail ?? 'emailmu'}.',
      children: [
        CaseCard(
          locked: true,
          child: Row(children: [
            const Icon(Icons.info_outline, color: AppColors.detectiveGold),
            const Gap(AppSpace.md),
            Expanded(
              child: Text('Mode demo: belum ada server email. Kode kamu ${auth.demoCode}',
                  style: AppText.body),
            ),
          ]),
        ),
        CustomTextField(
          controller: _code,
          label: 'Kode verifikasi',
          hint: '6 digit',
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onSubmitted: (_) => _verify(),
          errorText: _err,
        ),
        const Gap(AppSpace.xl),
        PrimaryButton(label: 'Verifikasi', icon: Icons.verified_outlined, onPressed: _verify),
        const Gap(AppSpace.sm),
        Center(
          child: TextButton(
            onPressed: () {
              auth.resendCode();
              setState(() => _err = null);
              showMsg(context, 'Kode baru dikirim. Kode demo: ${auth.demoCode}');
            },
            child: const Text('Kirim ulang kode'),
          ),
        ),
      ],
    );
  }
}
