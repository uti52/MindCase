import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/difficulty_badge.dart';
import 'package:app/widgets/primary_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LobbyScreen extends StatelessWidget {
  const LobbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = game.current;

    // bots berasal dari lib/data/case_data.dart.
    final players = [game.name, ...bots.map((bot) => bot[0])];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MULTIPLAYER / FIELD OFFICE',
              style: AppText.mono.copyWith(color: AppColors.rust, fontSize: 8),
            ),
            const SizedBox(height: 3),
            const Text('Ruang investigasi', style: AppText.title),
          ],
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(19, 12, 19, 30),
              children: [
                // =================================================
                // ROOM HEADER
                // =================================================

                Container(
                  padding: const EdgeInsets.all(21),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF3B4940),
                        Color(0xFF202A25),
                        Color(0xFF151D1A),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.detectiveGold.withValues(alpha: .38),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.radio_button_checked_rounded,
                            size: 12,
                            color: AppColors.successText,
                          ),
                          const SizedBox(width: 7),
                          Text(
                            'SESSION READY',
                            style: AppText.mono.copyWith(
                              color: AppColors.successText,
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.radar_rounded,
                            color: AppColors.detectiveGold,
                            size: 21,
                          ),
                        ],
                      ),
                      const SizedBox(height: 23),
                      Text(
                        'Satu tim.\nSatu kebenaran.',
                        style: AppText.display.copyWith(fontSize: 34),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Ruang investigasi telah disiapkan. '
                        'Undang rekanmu menggunakan kode berikut.',
                        style: AppText.small,
                      ),
                      const SizedBox(height: 19),

                      // ROOM CODE
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: .20),
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: AppColors.detectiveGold.withValues(
                              alpha: .28,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'ROOM ACCESS CODE',
                                    style: AppText.mono.copyWith(
                                      fontSize: 7.5,
                                      color: AppColors.muted,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    game.room,
                                    style: AppText.display.copyWith(
                                      fontSize: 29,
                                      color: AppColors.goldSoft,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton.filledTonal(
                              onPressed: () async {
                                await Clipboard.setData(
                                  ClipboardData(text: game.room),
                                );

                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context)
                                  ..hideCurrentSnackBar()
                                  ..showSnackBar(
                                    const SnackBar(
                                      content: Text('Kode ruangan disalin.'),
                                    ),
                                  );
                              },
                              icon: const Icon(Icons.copy_rounded),
                              tooltip: 'Salin kode',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 19),

                // =================================================
                // ACTIVE DOSSIER
                // =================================================
                CaseCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'ACTIVE DOSSIER',
                              style: AppText.mono.copyWith(
                                color: AppColors.rust,
                              ),
                            ),
                          ),
                          DifficultyBadge(c.level),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Row(
                        children: [
                          Container(
                            width: 54,
                            height: 62,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF445247), Color(0xFF17211D)],
                              ),
                              borderRadius: BorderRadius.circular(9),
                              border: Border.all(
                                color: AppColors.detectiveGold.withValues(
                                  alpha: .35,
                                ),
                              ),
                            ),
                            child: Icon(
                              c.icon,
                              color: AppColors.detectiveGold,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 13),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(c.title, style: AppText.title),
                                const SizedBox(height: 4),
                                Text(c.place, style: AppText.small),
                                const SizedBox(height: 5),
                                Text(
                                  '${c.suspects.length} SUSPECTS  ·  '
                                  '${c.clues.length} CLUES',
                                  style: AppText.mono.copyWith(
                                    fontSize: 7.5,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 19),

                // =================================================
                // TEAM MEMBERS
                // =================================================
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'DETECTIVE SQUAD',
                        style: AppText.mono.copyWith(color: AppColors.rust),
                      ),
                    ),
                    Text(
                      '${players.length} MEMBERS',
                      style: AppText.mono.copyWith(
                        color: AppColors.muted,
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                CaseCard(
                  child: Column(
                    children: [
                      for (var i = 0; i < players.length; i++) ...[
                        if (i > 0) const Divider(height: 18),

                        Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: i == 0
                                    ? AppColors.detectiveGold.withValues(
                                        alpha: .14,
                                      )
                                    : AppColors.panelHighlight,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(
                                i == 0
                                    ? Icons.person_rounded
                                    : Icons.smart_toy_outlined,
                                color: i == 0
                                    ? AppColors.detectiveGold
                                    : AppColors.muted,
                                size: 19,
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    i == 0
                                        ? '${players[i]} (kamu)'
                                        : players[i],
                                    style: AppText.title.copyWith(fontSize: 13),
                                  ),
                                  Text(
                                    i == 0 ? 'SESSION HOST' : 'AI TEAMMATE',
                                    style: AppText.mono.copyWith(
                                      fontSize: 7,
                                      color: AppColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.circle,
                              size: 7,
                              color: i == 0
                                  ? AppColors.successText
                                  : AppColors.detectiveGold,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'READY',
                              style: AppText.mono.copyWith(
                                fontSize: 7,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ],

                      const SizedBox(height: 13),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.rust.withValues(alpha: .08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Mode co-op saat ini menggunakan simulasi '
                          'rekan AI. Multiplayer antarpemain membutuhkan '
                          'backend real-time.',
                          style: AppText.caption,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 19),

                // =================================================
                // START INVESTIGATION
                // =================================================
                PrimaryButton(
                  label: 'Mulai investigasi bersama',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () {
                    game.start();

                    Navigator.pushReplacementNamed(context, AppRouter.play);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
