import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:flutter/material.dart';

/// Ikon Material per jenis bukti (konsisten di semua perangkat, tidak memakai emoji).
IconData kindIcon(String kind) => switch (kind) {
      'Dokumen' => Icons.description_outlined,
      'Rekaman' => Icons.mic_none_rounded,
      'Foto' => Icons.photo_camera_outlined,
      'Kode' => Icons.lock_outline_rounded,
      _ => Icons.search_rounded,
    };

class ClueTitle extends StatelessWidget {
  const ClueTitle(this.clue, {super.key});
  final Clue clue;

  @override
  Widget build(BuildContext context) => Row(children: [
        Icon(kindIcon(clue.kind), color: AppColors.detectiveGold, size: AppSpace.xl),
        const Gap(AppSpace.sm),
        Expanded(child: Text(clue.title, style: AppText.title)),
      ]);
}
