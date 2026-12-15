import 'package:flutter/material.dart';

import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_typography.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/difficulty_badge.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:app/widgets/investigation_save_status.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Widget _scoreRow(String label, int score, int maxScore, IconData icon) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.detectiveGold, size: 17),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    label,
                    style: AppText.body.copyWith(fontSize: 12.5),
                  ),
                ),
                Text(
                  '$score / $maxScore',
                  style: AppText.mono.copyWith(fontSize: 9),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: maxScore == 0 ? 0 : score / maxScore,
                minHeight: 4,
                backgroundColor: AppColors.panelHighlight,
                color: score == maxScore
                    ? AppColors.successText
                    : AppColors.detectiveGold,
              ),
            ),
          ],
        ),
      );

  Widget _detail(String number, String title, String body) => CaseCard(
    padding: const EdgeInsets.all(15),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 29,
          height: 29,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.rust.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            number,
            style: AppText.mono.copyWith(color: AppColors.rust, fontSize: 9),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppText.title.copyWith(fontSize: 13)),
              const SizedBox(height: 5),
              Text(
                body,
                style: AppText.small.copyWith(
                  color: AppColors.mistWhite.withValues(alpha: .82),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final r = game.result;
    if (r == null) return const Scaffold(body: SizedBox.shrink());
    final c = game.current;
    final win = r.suspectPts == 40;
    final statusColor = win ? AppColors.successText : AppColors.errorText;
    return ListenableBuilder(
      listenable: game,
      builder: (context, _) => PopScope(
        canPop: game.resultSaved && !game.savingResult,
        child: Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CASE ARCHIVE  /  FINAL REPORT',
                  style: AppText.mono.copyWith(
                    color: AppColors.rust,
                    fontSize: 8,
                  ),
                ),
                const SizedBox(height: 3),
                const Text('Laporan investigasi', style: AppText.title),
              ],
            ),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(19, 12, 19, 34),
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 22, 20, 21),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF3B4840),
                              Color(0xFF202A25),
                              Color(0xFF151D1A),
                            ],
                          ),
                          border: Border.all(
                            color: statusColor.withValues(alpha: .55),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              right: -8,
                              top: 6,
                              child: Icon(
                                Icons.fingerprint_rounded,
                                size: 150,
                                color: Colors.white.withValues(alpha: .035),
                              ),
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'FILE  ${c.id.toUpperCase()}  /  ${c.place.toUpperCase()}',
                                        style: AppText.mono.copyWith(
                                          fontSize: 7.5,
                                        ),
                                      ),
                                    ),
                                    Transform.rotate(
                                      angle: -.12,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: statusColor,
                                            width: 1.4,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: Text(
                                          win ? 'SOLVED' : 'UNRESOLVED',
                                          style: AppText.mono.copyWith(
                                            color: statusColor,
                                            fontSize: 8,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 22),
                                SizedBox(
                                  width: 112,
                                  height: 112,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      SizedBox.expand(
                                        child: CircularProgressIndicator(
                                          value: r.total / 100,
                                          strokeWidth: 5,
                                          backgroundColor: Colors.white
                                              .withValues(alpha: .10),
                                          color: AppColors.detectiveGold,
                                          strokeCap: StrokeCap.round,
                                        ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            '${r.total}',
                                            style: AppText.display.copyWith(
                                              fontSize: 43,
                                              color: AppColors.goldSoft,
                                            ),
                                          ),
                                          Text(
                                            'OUT OF 100',
                                            style: AppText.mono.copyWith(
                                              fontSize: 7,
                                              color: AppColors.muted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  win
                                      ? 'Kasus terpecahkan.'
                                      : 'Masih ada yang terlewat.',
                                  style: AppText.h1.copyWith(
                                    color: statusColor,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  c.title,
                                  style: AppText.body.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  win
                                      ? 'Kerja bagus, detektif. Rangkaian petunjuk berhasil disatukan.'
                                      : 'Baca kembali laporan dan periksa hubungan antar-bukti.',
                                  style: AppText.small,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 13),
                                DifficultyBadge(c.level),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 21),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'PENILAIAN AKHIR',
                            style: AppText.mono.copyWith(color: AppColors.rust),
                          ),
                        ),
                        Text(
                          'CASE REVIEW',
                          style: AppText.mono.copyWith(
                            color: AppColors.muted,
                            fontSize: 8,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    CaseCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _scoreRow(
                            'Identifikasi pelaku',
                            r.suspectPts,
                            40,
                            Icons.person_search_outlined,
                          ),
                          _scoreRow(
                            'Ketepatan motif',
                            r.motifPts,
                            30,
                            Icons.psychology_alt_outlined,
                          ),
                          _scoreRow(
                            'Bukti pendukung',
                            r.evidencePts,
                            30,
                            Icons.fact_check_outlined,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    _detail(
                      '01',
                      'Identifikasi pelaku · ${r.suspectPts}/40',
                      win
                          ? 'Tepat. ${c.culpritName} adalah orang yang bertanggung jawab.'
                          : 'Pelaku sebenarnya adalah ${c.culpritName}.',
                    ),
                    _detail(
                      '02',
                      'Motif · ${r.motifPts}/30',
                      r.motifPts > 0
                          ? 'Motif berhasil diidentifikasi. ${c.resolution}'
                          : 'Motif yang benar: ${c.motifs[c.motif]}. ${c.resolution}',
                    ),
                    _detail(
                      '03',
                      'Kelengkapan bukti · ${r.evidencePts}/30',
                      'Bukti kunci terpilih ${r.hit} dari ${c.keyEvidence.length}. '
                          '${r.bad > 0 ? '${r.bad} bukti kurang relevan mengurangi nilai. ' : ''}'
                          'Bukti utama: ${c.keyEvidence.map((k) => c.clue(k).title).join(', ')}.',
                    ),
                    const SizedBox(height: 10),
                    const InvestigationSaveStatus(),
                    const SizedBox(height: 20),
                    ListenableBuilder(
                      listenable: game,
                      builder: (context, _) {
                        final ready = game.resultSaved && !game.savingResult;
                        return Column(
                          children: [
                            PrimaryButton(
                              label: 'Ulangi investigasi',
                              icon: Icons.replay_rounded,
                              onPressed: ready
                                  ? () {
                                      game.start();
                                      Navigator.pushReplacementNamed(
                                        context,
                                        AppRouter.play,
                                      );
                                    }
                                  : null,
                            ),
                            const SizedBox(height: 9),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: ready
                                    ? () => Navigator.pushNamedAndRemoveUntil(
                                        context,
                                        AppRouter.home,
                                        (_) => false,
                                      )
                                    : null,
                                icon: const Icon(Icons.folder_open_rounded),
                                label: const Text('Kembali ke arsip kasus'),
                              ),
                            ),
                            if (!ready && !game.savingResult)
                              TextButton(
                                onPressed: () async {
                                  final discard = await showDialog<bool>(
                                    context: context,
                                    builder: (dialogContext) => AlertDialog(
                                      title: const Text(
                                        'Buang hasil yang belum tersimpan?',
                                      ),
                                      content: const Text(
                                        'Hasil investigasi ini akan hilang.',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(
                                            dialogContext,
                                            false,
                                          ),
                                          child: const Text('Batal'),
                                        ),
                                        TextButton(
                                          onPressed: () => Navigator.pop(
                                            dialogContext,
                                            true,
                                          ),
                                          child: const Text('Buang'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (discard == true && context.mounted) {
                                    Navigator.pushNamedAndRemoveUntil(
                                      context,
                                      AppRouter.home,
                                      (_) => false,
                                    );
                                  }
                                },
                                child: const Text('Keluar tanpa menyimpan'),
                              ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
