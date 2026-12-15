import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../state/game_state.dart';

class InvestigationSaveStatus extends StatelessWidget {
  const InvestigationSaveStatus({super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: game,
    builder: (context, _) => Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.divider),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          if (game.savingResult)
            const CircularProgressIndicator(color: AppColors.orange)
          else
            Icon(
              game.resultSaved
                  ? Icons.cloud_done_outlined
                  : Icons.cloud_off_outlined,
              color: AppColors.orange,
              size: 36,
            ),
          const SizedBox(height: 12),
          Text(
            game.savingResult
                ? 'Saving Investigation...'
                : game.resultSaved
                ? 'Investigation Saved'
                : 'Not Saved',
            style: AppText.special(size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            game.resultSaved
                ? 'Hasil tersimpan pada akun kamu.'
                : game.resultSaveError ?? 'Hasil belum tersimpan.',
            textAlign: TextAlign.center,
            style: AppText.inter(size: 12),
          ),
          if (!game.savingResult && !game.resultSaved)
            FilledButton.icon(
              onPressed: game.pendingResult == null
                  ? null
                  : game.retrySaveInvestigation,
              icon: const Icon(Icons.refresh),
              label: const Text('Simpan Ulang'),
            ),
        ],
      ),
    ),
  );
}
