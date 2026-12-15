import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/app_typography.dart';

IconData kindIcon(String kind) {
  switch (kind.trim().toLowerCase()) {
    case 'foto':
    case 'gambar':
    case 'photo':
      return Icons.image_outlined;

    case 'dokumen':
    case 'surat':
    case 'catatan':
    case 'document':
      return Icons.description_outlined;

    case 'audio':
    case 'rekaman':
    case 'suara':
      return Icons.headphones_outlined;

    case 'video':
    case 'cctv':
      return Icons.videocam_outlined;

    case 'sandi':
    case 'kode':
    case 'cipher':
      return Icons.lock_outline;

    case 'saksi':
    case 'kesaksian':
      return Icons.record_voice_over_outlined;

    case 'lokasi':
      return Icons.location_on_outlined;

    case 'barang':
    case 'benda':
    case 'fisik':
      return Icons.inventory_2_outlined;

    default:
      return Icons.search_outlined;
  }
}

class ClueTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const ClueTitle({
    super.key,
    required this.title,
    this.icon = Icons.search_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 21, color: AppColors.orange),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: AppTypography.courier(size: 18, color: AppColors.navy),
          ),
        ),
      ],
    );
  }
}
