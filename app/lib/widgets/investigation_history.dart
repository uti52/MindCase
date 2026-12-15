import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../state/game_state.dart';

class InvestigationHistory extends StatelessWidget {
  const InvestigationHistory({super.key});
  String formatDate(dynamic value) {
    final date = DateTime.tryParse(value?.toString() ?? '')?.toLocal();
    return date == null ? '-' : '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: game,
    builder: (context, _) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Investigation History', style: AppText.courier(size: 24)),
        const SizedBox(height: 12),
        if (game.loadingProgress)
          const Center(
            child: CircularProgressIndicator(color: AppColors.orange),
          )
        else if (game.progressError != null)
          TextButton(
            onPressed: game.loadUserProgress,
            child: Text(game.progressError!),
          )
        else if (game.investigationHistory.isEmpty)
          Text('Belum ada hasil investigasi.', style: AppText.inter())
        else
          for (final item in game.investigationHistory)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  Icon(
                    item['is_correct'] == true
                        ? Icons.verified_outlined
                        : Icons.folder_open_outlined,
                    color: AppColors.orange,
                    size: 30,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['case_title']?.toString() ?? '-',
                          style: AppText.courier(size: 17),
                        ),
                        Text(
                          item['is_correct'] == true
                              ? 'CASE CLOSED'
                              : 'CASE UNSOLVED',
                          style: AppText.inter(size: 11),
                        ),
                        Text(
                          '${item['difficulty']} • ${item['game_mode']} • ${formatDate(item['completed_at'])}',
                          style: AppText.inter(size: 11),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${item['score']}/100',
                    style: AppText.courier(size: 18, color: AppColors.orange),
                  ),
                ],
              ),
            ),
      ],
    ),
  );
}
