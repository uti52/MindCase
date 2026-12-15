import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/auth_service.dart';
import '../../widgets/auth_shell.dart';

class Register3 extends StatelessWidget {
  const Register3({super.key});

  Widget missionItem(IconData icon, String title, String subtitle, int index) {
    return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.divider),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.orange),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.inter(weight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppText.inter(
                        size: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate(delay: Duration(milliseconds: index * 120))
        .fadeIn()
        .slideY(begin: .08, end: 0);
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: false,
      title: 'Your mission begins.',
      subtitle:
          'Selamat datang, ${auth.displayName}. '
          'Persiapkan investigasimu.',
      children: [
        missionItem(
          Icons.search,
          'Investigate',
          'Temukan barang bukti yang tersembunyi.',
          0,
        ),
        missionItem(
          Icons.record_voice_over_outlined,
          'Analyze',
          'Pelajari informasi dan kesaksian.',
          1,
        ),
        missionItem(
          Icons.hub_outlined,
          'Connect',
          'Hubungkan petunjuk di papan bukti.',
          2,
        ),
        missionItem(
          Icons.gavel_outlined,
          'Solve',
          'Tentukan pelaku dan motifnya.',
          3,
        ),
        const SizedBox(height: 16),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: AppColors.navy,
            minimumSize: const Size(0, 50),
          ),
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRouter.home,
              (_) => false,
            );
          },
          child: Text(
            'Mulai Investigasi',
            style: AppText.inter(weight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
