import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/case_data.dart';
import '../../state/game_state.dart';
import '../../widgets/evidence_board.dart';

class CaseScreen extends StatefulWidget {
  const CaseScreen({super.key});

  @override
  State<CaseScreen> createState() => _CaseScreenState();
}

class _CaseScreenState extends State<CaseScreen> {
  int tab = 0;

  final chatController = TextEditingController();

  @override
  void dispose() {
    chatController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title, String subtitle, {bool special = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 40, height: 4, color: AppColors.orange),
          const SizedBox(height: 16),
          Text(
            title,
            style: special
                ? AppText.special(size: 28)
                : AppText.courier(size: 28),
          ),
          const SizedBox(height: 8),
          Text(subtitle, style: AppText.inter(color: AppColors.textSecondary)),
        ],
      ),
    ).animate().fadeIn().slideY(begin: .05, end: 0);
  }

  Widget dossier(Widget child, {int index = 0}) {
    return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: child,
        )
        .animate(
          delay: Duration(milliseconds: (index * 70).clamp(0, 350).toInt()),
        )
        .fadeIn(duration: 350.ms)
        .slideY(begin: .04, end: 0);
  }

  Future<void> unlockClue(Clue clue) async {
    final controller = TextEditingController();

    final answer = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          title: Text('Decode the evidence', style: AppText.courier(size: 23)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  clue.cipher ?? '-',
                  textAlign: TextAlign.center,
                  style: AppText.courier(size: 26, color: AppColors.orange),
                ),
              ),
              const SizedBox(height: 14),
              Text(clue.hint ?? '', style: AppText.inter(size: 12)),
              const SizedBox(height: 14),
              TextField(
                controller: controller,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(labelText: 'Jawaban sandi'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, controller.text);
              },
              child: const Text('Buka Bukti'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (answer == null || !mounted) return;

    final success = game.tryCode(clue.id, answer);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Bukti baru berhasil ditemukan.'
              : 'Jawaban sandi belum tepat.',
        ),
      ),
    );
  }

  // TAB 1: BARANG BUKTI
  Widget evidenceTab() {
    return ListenableBuilder(
      listenable: game.evidenceChanges,
      builder: (context, _) {
        final c = game.current;

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            sectionTitle('Evidence Files', 'Periksa setiap barang bukti.'),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.navy,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EVIDENCE PROGRESS',
                    style: AppText.inter(size: 11, color: AppColors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${game.found.length} / '
                    '${c.clues.length}',
                    style: AppText.courier(size: 34, color: AppColors.white),
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: c.clues.isEmpty
                        ? 0
                        : game.found.length / c.clues.length,
                    color: AppColors.orange,
                    backgroundColor: AppColors.panelHighlight,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            for (var i = 0; i < c.clues.length; i++)
              if (game.found.contains(c.clues[i].id))
                dossier(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.navy,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.inventory_2_outlined,
                              color: AppColors.orange,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'EVIDENCE '
                                  '${c.clues[i].id.toUpperCase()}',
                                  style: AppText.inter(size: 10),
                                ),
                                Text(
                                  c.clues[i].title,
                                  style: AppText.courier(size: 20),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      if (c.clues[i].kind == 'Foto')
                        Container(
                          height: 120,
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: const Icon(
                              Icons.image_search,
                              size: 55,
                              color: AppColors.orange,
                            ).animate().fadeIn(duration: 500.ms),
                          ),
                        ),

                      Text(c.clues[i].detail, style: AppText.inter()),

                      const SizedBox(height: 12),

                      Text(
                        c.clues[i].kind.toUpperCase(),
                        style: AppText.courier(size: 11),
                      ),
                    ],
                  ),
                  index: i,
                )
              else if (c.clues[i].cipher != null)
                dossier(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        color: AppColors.navy,
                        size: 32,
                      ),
                      const SizedBox(height: 12),
                      Text(c.clues[i].title, style: AppText.courier(size: 20)),
                      const SizedBox(height: 8),
                      Text(
                        'Bukti ini dilindungi sandi.',
                        style: AppText.inter(),
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () {
                          unlockClue(c.clues[i]);
                        },
                        child: const Text('Pecahkan Sandi'),
                      ),
                    ],
                  ),
                  index: i,
                ),
          ],
        );
      },
    );
  }

  // TAB 2: SAKSI
  Widget witnessTab() {
    return ListenableBuilder(
      listenable: game.witnessChanges,
      builder: (context, _) {
        final witnesses = game.current.witnesses;

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            sectionTitle(
              'Witness Files',
              'Dengarkan kesaksian untuk '
                  'menemukan petunjuk tambahan.',
            ),

            for (var i = 0; i < witnesses.length; i++)
              dossier(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.navy,
                          child: Icon(
                            Icons.person_outline,
                            color: AppColors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'WITNESS ${i + 1}',
                                style: AppText.inter(size: 10),
                              ),
                              Text(
                                witnesses[i].name,
                                style: AppText.courier(size: 20),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    if (game.asked.contains(i))
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.navySoft,
                          borderRadius: BorderRadius.circular(10),
                          border: const Border(
                            left: BorderSide(color: AppColors.orange, width: 3),
                          ),
                        ),
                        child: Text(
                          witnesses[i].statement,
                          style: AppText.inter(),
                        ),
                      ).animate().fadeIn(duration: 350.ms)
                    else
                      FilledButton.icon(
                        onPressed: () {
                          game.ask(i);
                        },
                        icon: const Icon(Icons.record_voice_over),
                        label: const Text('Wawancarai Saksi'),
                      ),
                  ],
                ),
                index: i,
              ),
          ],
        );
      },
    );
  }

  // TAB 3: PAPAN BUKTI
  Widget boardTab() {
    return Container(
      color: AppColors.navy,
      child: ListenableBuilder(
        listenable: game.boardChanges,
        builder: (context, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Investigation Board',
                      style: AppText.caveat(size: 34, color: AppColors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pilih dua bukti untuk dihubungkan.',
                      style: AppText.courier(size: 12, color: AppColors.white),
                    ),
                  ],
                ),
              ),
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: EvidenceBoard(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${game.picks.length}/2 bukti dipilih',
                      textAlign: TextAlign.center,
                      style: AppText.courier(size: 13, color: AppColors.white),
                    ),
                    const SizedBox(height: 10),
                    FilledButton.icon(
                      onPressed: game.picks.length != 2
                          ? null
                          : () {
                              final error = game.link();

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    error ?? 'Hubungan bukti ditemukan.',
                                  ),
                                ),
                              );
                            },
                      icon: const Icon(Icons.hub_outlined),
                      label: const Text('Hubungkan Bukti'),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.white,
                        side: const BorderSide(color: AppColors.orange),
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              backgroundColor: AppColors.white,
                              title: Text(
                                'Investigator Notes',
                                style: AppText.caveat(size: 28),
                              ),
                              content: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (game.insights.isEmpty)
                                      Text(
                                        'Belum ada hubungan.',
                                        style: AppText.courier(size: 14),
                                      ),
                                    for (final insight in game.insights)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 12,
                                        ),
                                        child: Text(
                                          insight,
                                          style: AppText.courier(size: 14),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Text('Temuan (${game.insights.length})'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // TAB 4: CHAT DISKUSI
  Widget chatTab() {
    if (!game.multiplayer) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.forum_outlined, size: 60, color: AppColors.navy),
              const SizedBox(height: 16),
              Text('Team Discussion', style: AppText.courier()),
              const SizedBox(height: 12),
              Text(
                'Chat tersedia dalam mode multiplayer.',
                textAlign: TextAlign.center,
                style: AppText.inter(),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: sectionTitle(
            'Team Discussion',
            'Diskusikan bukti bersama tim simulasi.',
          ),
        ),
        Expanded(
          child: ListenableBuilder(
            listenable: game.chatChanges,
            builder: (context, _) {
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: game.chat.length,
                itemBuilder: (context, index) {
                  final msg = game.chat[index];
                  final isMe = msg.name == game.name;

                  return KeyedSubtree(
                    key: ObjectKey(msg),
                    child:
                        Align(
                              alignment: isMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                constraints: const BoxConstraints(
                                  maxWidth: 330,
                                ),
                                margin: const EdgeInsets.only(bottom: 14),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: isMe
                                      ? AppColors.navy
                                      : AppColors.navySoft,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      msg.name,
                                      style: AppText.courier(
                                        size: 13,
                                        color: isMe
                                            ? AppColors.orange
                                            : AppColors.navy,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      msg.text,
                                      style: AppText.inter(
                                        color: isMe
                                            ? AppColors.white
                                            : AppColors.navy,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 200.ms)
                            .slideX(
                              begin: isMe ? .08 : -.08,
                              end: 0,
                              duration: 250.ms,
                            ),
                  );
                },
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: chatController,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => sendMessage(),
                  decoration: const InputDecoration(hintText: 'Tulis pesan...'),
                ),
              ),
              const SizedBox(width: 10),
              IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.orange,
                  foregroundColor: AppColors.navy,
                ),
                onPressed: sendMessage,
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void sendMessage() {
    final message = chatController.text.trim();
    if (message.isEmpty) return;

    game.send(message);
    chatController.clear();
  }

  // TAB 5: PUTUSAN
  Widget choiceTile(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? AppColors.orangeSoft : AppColors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? AppColors.orange : AppColors.divider,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.check_circle : Icons.circle_outlined,
                color: selected ? AppColors.orange : AppColors.navy,
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: AppText.inter())),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> submitVerdict() async {
    if (game.suspect == null || game.motif == null || game.evidence.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih pelaku, motif, dan minimal satu bukti.'),
        ),
      );

      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.white,
        title: Text('Final Verdict', style: AppText.special(size: 24)),
        content: Text(
          'Kirim putusan akhir? Jawaban tidak dapat diubah.',
          style: AppText.inter(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Kirim Putusan'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    if (game.submit()) {
      unawaited(game.saveInvestigation());
      Navigator.pushReplacementNamed(context, AppRouter.result);
    }
  }

  Widget verdictTab() {
    final c = game.current;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Center(
          child: Icon(Icons.gavel_outlined, size: 58, color: AppColors.orange),
        ),
        const SizedBox(height: 16),

        sectionTitle(
          'Final Verdict',
          'Satukan seluruh petunjuk '
              'dan tentukan kesimpulan.',
          special: true,
        ),

        dossier(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('01. Siapa pelakunya?', style: AppText.special(size: 22)),
              const SizedBox(height: 16),
              ValueListenableBuilder<String?>(
                valueListenable: game.suspectSelection,
                builder: (context, selected, _) {
                  return Column(
                    children: [
                      for (final entry in c.suspects.entries)
                        choiceTile(
                          entry.value,
                          selected == entry.key,
                          () => game.choose(s: entry.key),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),

        dossier(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('02. Apa motifnya?', style: AppText.special(size: 22)),
              const SizedBox(height: 16),
              ValueListenableBuilder<String?>(
                valueListenable: game.motifSelection,
                builder: (context, selected, _) {
                  return Column(
                    children: [
                      for (final entry in c.motifs.entries)
                        choiceTile(
                          entry.value,
                          selected == entry.key,
                          () => game.choose(m: entry.key),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
          index: 1,
        ),

        dossier(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('03. Bukti pendukung', style: AppText.special(size: 22)),
              const SizedBox(height: 16),
              for (final id in game.found)
                ValueListenableBuilder<bool>(
                  valueListenable: game.evidenceSelection(id),
                  builder: (context, selected, _) {
                    return choiceTile(
                      c.clue(id).title,
                      selected,
                      () => game.toggleEvidence(id),
                    );
                  },
                ),
            ],
          ),
          index: 2,
        ),

        FilledButton.icon(
          onPressed: submitVerdict,
          icon: const Icon(Icons.gavel),
          label: const Text('Kirim Putusan'),
        ),
      ],
    );
  }

  Widget activeTab() {
    switch (tab) {
      case 0:
        return evidenceTab();
      case 1:
        return witnessTab();
      case 2:
        return boardTab();
      case 3:
        return chatTab();
      default:
        return verdictTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = game.current;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        toolbarHeight: 72,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CASE FILE / ${c.id.toUpperCase()}',
              style: AppText.inter(size: 10, color: AppColors.orange),
            ),
            const SizedBox(height: 4),
            Text(
              c.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.courier(size: 17, color: AppColors.white),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(key: ValueKey(tab), child: activeTab()),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.navy,
        selectedItemColor: AppColors.orange,
        unselectedItemColor: AppColors.white,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        onTap: (index) {
          setState(() => tab = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Bukti',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.record_voice_over),
            label: 'Saksi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.hub_outlined),
            label: 'Papan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.forum_outlined),
            label: 'Tim',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'Putusan'),
        ],
      ),
    );
  }
}
