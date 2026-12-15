import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_text_styles.dart';
import '../../state/game_state.dart';
import '../../data/case_data.dart';

class LobbyScreen extends StatelessWidget {
  const LobbyScreen({super.key});

  Widget member(String name, String role, int index) {
    return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.divider),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: AppColors.navy,
                child: Icon(Icons.person_outline, color: AppColors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppText.courier(size: 18)),
                    Text(role, style: AppText.inter(size: 12)),
                  ],
                ),
              ),
              const Icon(Icons.check_circle_outline, color: AppColors.orange),
            ],
          ),
        )
        .animate(delay: Duration(milliseconds: index * 100))
        .fadeIn()
        .slideY(begin: .05, end: 0);
  }

  @override
  Widget build(BuildContext context) {
    final c = game.current;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        title: Text(
          'Investigation Lobby',
          style: AppText.courier(size: 21, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        color: AppColors.orange,
                        size: 38,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'CONFIDENTIAL ACCESS CODE',
                        style: AppText.inter(size: 11, color: AppColors.white),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        game.room,
                        style: AppText.courier(
                          size: 36,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.white,
                          side: const BorderSide(color: AppColors.orange),
                        ),
                        onPressed: () async {
                          await Clipboard.setData(
                            ClipboardData(text: game.room),
                          );

                          if (!context.mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Kode ruangan disalin.'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy),
                        label: const Text('Salin kode'),
                      ),
                    ],
                  ),
                ).animate().fadeIn().scale(
                  begin: const Offset(.96, .96),
                  end: const Offset(1, 1),
                ),

                const SizedBox(height: 24),

                Text('Selected Case', style: AppText.courier(size: 23)),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.divider),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(c.icon, size: 42, color: AppColors.navy),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c.title, style: AppText.courier(size: 20)),
                            Text(c.place, style: AppText.inter(size: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                Text('Investigation Team', style: AppText.courier(size: 23)),

                const SizedBox(height: 14),

                member(game.name, 'Detective • You', 0),

                for (var i = 0; i < bots.length; i++)
                  member(bots[i][0], 'Simulated teammate', i + 1),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: AppColors.orange,
                            shape: BoxShape.circle,
                          ),
                        )
                        .animate(
                          onPlay: (controller) {
                            controller.repeat(reverse: true);
                          },
                        )
                        .scale(
                          begin: const Offset(.8, .8),
                          end: const Offset(1.2, 1.2),
                          duration: 900.ms,
                        ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Tim simulasi siap melakukan '
                        'investigasi.',
                        style: AppText.inter(size: 12),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: AppColors.navy,
                    minimumSize: const Size(0, 50),
                  ),
                  onPressed: () {
                    game.start();

                    Navigator.pushReplacementNamed(context, AppRouter.play);
                  },
                  icon: const Icon(Icons.search),
                  label: const Text('Mulai Investigasi'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
