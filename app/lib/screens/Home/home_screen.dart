import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/case_data.dart';
import '../../services/auth_service.dart';
import '../../state/game_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Difficulty? selectedDifficulty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) game.loadUserProgress();
    });
  }

  List<CaseFile> get filteredCases {
    if (selectedDifficulty == null) return allCases;

    return allCases.where((c) => c.level == selectedDifficulty).toList();
  }

  void openCase(CaseFile c) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.divider,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(c.icon, size: 90, color: AppColors.orange),
                ),
                const SizedBox(height: 20),
                Text(
                  'CASE FILE / ${c.id.toUpperCase()}',
                  style: AppText.courier(size: 12),
                ),
                const SizedBox(height: 8),
                Text(c.title, style: AppText.special(size: 28)),
                const SizedBox(height: 8),
                Text(
                  '${c.place} • ${c.level.label}',
                  style: AppText.inter(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 20),
                Text(c.intro, style: AppText.inter()),
                const SizedBox(height: 24),
                Text(
                  '${c.clues.length} bukti • '
                  '${c.witnesses.length} saksi',
                  style: AppText.inter(weight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: AppColors.navy,
                    minimumSize: const Size(0, 50),
                  ),
                  onPressed: () {
                    game.selectCase(c);
                    game.room = '';
                    game.start();

                    Navigator.pop(sheetContext);
                    Navigator.pushNamed(context, AppRouter.play);
                  },
                  icon: const Icon(Icons.person_outline),
                  label: const Text('Investigasi Solo'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.navy,
                    minimumSize: const Size(0, 50),
                  ),
                  onPressed: () {
                    game.selectCase(c);
                    game.createRoom();

                    Navigator.pop(sheetContext);
                    Navigator.pushNamed(context, AppRouter.lobby);
                  },
                  icon: const Icon(Icons.group_outlined),
                  label: const Text('Buat Ruangan Tim'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> joinRoom() async {
    final controller = TextEditingController();

    final code = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          title: Text('Gabung Investigasi', style: AppText.courier(size: 22)),
          content: TextField(
            controller: controller,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(
              labelText: 'Kode ruangan',
              hintText: 'MC-1234',
            ),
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
              child: const Text('Gabung'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (code == null || !mounted) return;

    if (game.joinRoom(code)) {
      Navigator.pushNamed(context, AppRouter.lobby);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kode ruangan tidak valid.')),
      );
    }
  }

  Widget metric(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.navy, size: 23),
            const SizedBox(height: 10),
            Text(value, style: AppText.courier(size: 25)),
            const SizedBox(height: 4),
            Text(label, style: AppText.inter(size: 11)),
          ],
        ),
      ),
    );
  }

  Widget caseTile(CaseFile c, int index) {
    final solved = game.solvedIds.contains(c.id);

    return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Material(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => openCase(c),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.divider),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 65,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppColors.navy,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(c.icon, color: AppColors.orange, size: 33),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FILE ${c.id.toUpperCase()}',
                            style: AppText.inter(
                              size: 10,
                              weight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(c.title, style: AppText.special(size: 19)),
                          const SizedBox(height: 6),
                          Text(
                            c.place,
                            style: AppText.inter(
                              size: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: [
                              Text(
                                c.level.label,
                                style: AppText.inter(
                                  size: 11,
                                  weight: FontWeight.w600,
                                ),
                              ),
                              if (solved)
                                Text(
                                  'CASE CLOSED',
                                  style: AppText.inter(
                                    size: 10,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.orange),
                  ],
                ),
              ),
            ),
          ),
        )
        .animate(
          delay: Duration(milliseconds: (index * 70).clamp(0, 350).toInt()),
        )
        .fadeIn(duration: 350.ms)
        .slideY(begin: .06, end: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const Icon(Icons.fingerprint, color: AppColors.orange, size: 30),
            const SizedBox(width: 10),
            Text(
              'MINDCASE',
              style: AppText.courier(size: 22, color: AppColors.white),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Profil pengguna',
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.profile);
            },
            icon: const Icon(Icons.account_circle_outlined, size: 30),
          ),
          const SizedBox(width: 12),
        ],
      ),

      body: SafeArea(
        child: ListenableBuilder(
          listenable: game,
          builder: (context, _) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    if (game.loadingProgress)
                      const LinearProgressIndicator(color: AppColors.orange),
                    if (game.progressError != null)
                      TextButton(
                        onPressed: game.loadUserProgress,
                        child: Text(game.progressError!),
                      ),
                    Text(
                      'INVESTIGATOR DASHBOARD',
                      style: AppText.inter(size: 11, weight: FontWeight.w700),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Hello, ${auth.displayName}.',
                      style: AppText.courier(size: 30),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Setiap petunjuk memiliki cerita.',
                      style: AppText.inter(color: AppColors.textSecondary),
                    ),

                    const SizedBox(height: 24),

                    Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'CONFIDENTIAL REPORT',
                                    style: AppText.inter(
                                      size: 10,
                                      color: AppColors.orange,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(
                                    Icons.folder_special,
                                    color: AppColors.orange,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'Kebenaran bersembunyi '
                                'di detail kecil.',
                                style: AppText.courier(
                                  size: 30,
                                  color: AppColors.white,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Pilih berkas kasus dan '
                                'mulai investigasimu.',
                                style: AppText.inter(color: AppColors.white),
                              ),
                              const SizedBox(height: 24),
                              LinearProgressIndicator(
                                value: allCases.isEmpty
                                    ? 0
                                    : game.solvedIds.length / allCases.length,
                                backgroundColor: AppColors.panelHighlight,
                                color: AppColors.orange,
                                minHeight: 5,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                '${game.solvedIds.length} / '
                                '${allCases.length} FILES CLOSED',
                                style: AppText.inter(
                                  size: 11,
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 450.ms)
                        .slideY(begin: .05, end: 0),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        metric(
                          'Kasus',
                          '${allCases.length}',
                          Icons.folder_open,
                        ),
                        const SizedBox(width: 10),
                        metric(
                          'Selesai',
                          '${game.solvedIds.length}',
                          Icons.check_circle_outline,
                        ),
                        const SizedBox(width: 10),
                        metric(
                          'Skor',
                          '${game.totalScore}',
                          Icons.emoji_events_outlined,
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    Text(
                      'Berkas Investigasi',
                      style: AppText.special(size: 28),
                    ),

                    const SizedBox(height: 14),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Semua'),
                          selected: selectedDifficulty == null,
                          selectedColor: AppColors.orangeSoft,
                          onSelected: (_) {
                            setState(() {
                              selectedDifficulty = null;
                            });
                          },
                        ),
                        for (final level in Difficulty.values)
                          ChoiceChip(
                            label: Text(level.label),
                            selected: selectedDifficulty == level,
                            selectedColor: AppColors.orangeSoft,
                            onSelected: (_) {
                              setState(() {
                                selectedDifficulty = level;
                              });
                            },
                          ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    for (var i = 0; i < filteredCases.length; i++)
                      caseTile(filteredCases[i], i),

                    const SizedBox(height: 20),

                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.orange,
                        foregroundColor: AppColors.navy,
                        minimumSize: const Size(0, 50),
                      ),
                      onPressed: joinRoom,
                      icon: const Icon(Icons.group_add),
                      label: const Text('Gabung Ruangan Tim'),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
