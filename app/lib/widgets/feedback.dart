import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Umpan balik singkat untuk tindakan yang berhasil atau gagal.
void showMsg(BuildContext context, String text, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              error ? Icons.error_outline : Icons.check_circle_outline,
              color: error ? AppColors.errorText : AppColors.successText,
            ),
            const Gap(AppSpace.sm),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
}

/// Dialog konfirmasi untuk tindakan yang tidak bisa dibatalkan.
Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String okLabel,
}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(okLabel),
        ),
      ],
    ),
  );
  return r ?? false;
}
