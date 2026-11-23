import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/widgets/auth_shell.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

/// Layar sambutan.
class Login2 extends StatelessWidget {
  const Login2({super.key});

  Widget _point(IconData icon, String title, String body) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpace.lg),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: AppColors.detectiveGold),
          const Gap(AppSpace.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppText.title),
              Text(body, style: AppText.small),
            ]),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: false,
      title: 'Selidiki kasus. Ungkap pelakunya.',
      subtitle: 'Permainan misteri detektif yang bisa dimainkan sendiri atau bersama tim.',
      children: [
        _point(Icons.folder_open, 'Kumpulkan bukti', 'Dokumen, rekaman, foto, dan kode rahasia.'),
        _point(Icons.hub, 'Hubungkan petunjuk', 'Uji teorimu di papan investigasi.'),
        _point(Icons.groups, 'Main bersama tim', 'Diskusikan temuan dalam satu ruangan.'),
        const Gap(AppSpace.md),
        PrimaryButton(
            label: 'Masuk',
            icon: Icons.login_rounded,
            onPressed: () => Navigator.pushNamed(context, AppRouter.login3)),
        const Gap(AppSpace.md),
        SecondaryButton(
            label: 'Buat akun',
            icon: Icons.person_add_alt_1_rounded,
            onPressed: () => Navigator.pushNamed(context, AppRouter.register)),
      ],
    );
  }
}
