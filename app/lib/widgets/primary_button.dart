import 'package:app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Tombol aksi utama. Gaya diambil dari AppTheme. [onPressed] null = nonaktif.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon ?? Icons.arrow_forward_rounded,
          size: AppSpace.xl - AppSpace.xs,
        ),
        label: Text(label),
      ),
    );
  }
}

/// Tombol aksi sekunder (bergaris).
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon ?? Icons.arrow_forward_rounded,
          size: AppSpace.xl - AppSpace.xs,
        ),
        label: Text(label),
      ),
    );
  }
}
