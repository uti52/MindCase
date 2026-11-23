import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Widget _card(String title, String body) => CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppText.title),
          const Gap(AppSpace.xs),
          Text(body, style: AppText.body),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final r = game.result;
    if (r == null) return const Scaffold(body: SizedBox.shrink());
    final win = r.suspectPts == 40;
    final color = win ? AppColors.successText : AppColors.errorText;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: const Text('Hasil investigasi')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(padding: const EdgeInsets.all(AppSpace.xl), children: [
              Center(
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(win ? Icons.check_circle_outline : Icons.error_outline, color: color),
                  const Gap(AppSpace.sm),
                  Text(win ? 'Kasus ditutup' : 'Kasus dibuka kembali',
                      style: AppText.title.copyWith(color: color)),
                ]),
              ),
              const Gap(AppSpace.md),
              Center(child: Text('${r.total}', style: AppText.display.copyWith(fontSize: 64))),
              const Center(child: Text('dari 100 poin', style: AppText.small)),
              const Gap(AppSpace.xl),
              _card('Pelaku: ${r.suspectPts} / 40',
                  win ? 'Tepat. Rina Maheswari yang bertanggung jawab.' : 'Bukan dia. Pelakunya Rina Maheswari.'),
              _card('Motif: ${r.motifPts} / 30',
                  r.motifPts > 0
                      ? 'Tepat. Hartono akan mengaudit koleksi dan pemalsuan lukisan akan terbongkar.'
                      : 'Motifnya menutupi pemalsuan lukisan sebelum audit.'),
              _card('Kelengkapan bukti: ${r.evidencePts} / 30',
                  'Bukti kunci terpilih ${r.hit} dari ${keyEvidence.length}'
                  '${r.bad > 0 ? ', ${r.bad} bukti kurang relevan mengurangi nilai' : ''}. '
                  'Bukti kunci: log CCTV, daftar kartu akses, log gerbang parkir, dan catatan berkode.'),
              const Gap(AppSpace.sm),
              PrimaryButton(
                label: 'Main lagi',
                icon: Icons.replay_rounded,
                onPressed: () {
                  game.start();
                  Navigator.pop(context);
                },
              ),
              const Gap(AppSpace.md),
              SecondaryButton(
                label: 'Tinjau kasus',
                icon: Icons.folder_open,
                onPressed: () => Navigator.pop(context),
              ),
              const Gap(AppSpace.sm),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.popUntil(context, ModalRoute.withName(AppRouter.home)),
                  child: const Text('Kembali ke beranda'),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
