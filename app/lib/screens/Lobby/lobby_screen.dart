import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/difficulty_badge.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class LobbyScreen extends StatelessWidget {
  const LobbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = game.current;
    final players = [game.name, ...bots.map((b) => b[0])];
    return Scaffold(
      appBar: AppBar(title: Text('Ruangan ${game.room}')),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.all(AppSpace.xl), children: [
          CaseCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [DifficultyBadge(c.level)]),
              const Gap(AppSpace.sm),
              Text(c.title, style: AppText.title),
              Text(c.place, style: AppText.caption),
            ]),
          ),
          CaseCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Pemain di ruangan', style: AppText.title),
              const Gap(AppSpace.sm),
              for (var i = 0; i < players.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  leading: const Icon(Icons.person_outline, color: AppColors.detectiveGold),
                  title: Text(i == 0 ? '${players[i]} (kamu)' : players[i], style: AppText.body),
                ),
              const Gap(AppSpace.sm),
              const Text(
                'Rekan tim masih simulasi. Sambungkan Firebase atau WebSocket di state/game_state.dart untuk pemain nyata.',
                style: AppText.caption,
              ),
            ]),
          ),
          PrimaryButton(
            label: 'Mulai investigasi',
            icon: Icons.play_arrow_rounded,
            onPressed: () {
              game.start();
              Navigator.pushReplacementNamed(context, AppRouter.play);
            },
          ),
        ]),
      ),
    );
  }
}
