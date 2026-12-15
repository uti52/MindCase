import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class FingerprintScan extends StatefulWidget {
  final double size;

  const FingerprintScan({super.key, this.size = 88});

  @override
  State<FingerprintScan> createState() => _FingerprintScanState();
}

class _FingerprintScanState extends State<FingerprintScan>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final reduceMotion = MediaQuery.of(context).disableAnimations;

    if (reduceMotion) {
      _controller.stop();
      _controller.value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),

        child: Stack(
          alignment: Alignment.center,

          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.navy,

                  borderRadius: BorderRadius.circular(14),

                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.30),
                    width: 1,
                  ),
                ),
              ),
            ),

            Icon(
              Icons.fingerprint,
              size: widget.size * 0.76,
              color: AppColors.white,
            ),

            AnimatedBuilder(
              animation: _controller,

              builder: (context, child) {
                return Positioned(
                  left: 6,
                  right: 6,

                  top: 5 + _controller.value * (widget.size - 12),

                  child: Container(
                    height: 2,

                    decoration: BoxDecoration(
                      color: AppColors.orange,

                      borderRadius: BorderRadius.circular(2),

                      boxShadow: [
                        BoxShadow(
                          color: AppColors.orange.withValues(alpha: 0.65),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const Positioned(top: 5, left: 5, child: ScanCorner()),

            const Positioned(
              top: 5,
              right: 5,
              child: RotatedBox(quarterTurns: 1, child: ScanCorner()),
            ),

            const Positioned(
              bottom: 5,
              right: 5,
              child: RotatedBox(quarterTurns: 2, child: ScanCorner()),
            ),

            const Positioned(
              bottom: 5,
              left: 5,
              child: RotatedBox(quarterTurns: 3, child: ScanCorner()),
            ),
          ],
        ),
      ),
    );
  }
}

class ScanCorner extends StatelessWidget {
  const ScanCorner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,

      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.orange, width: 2),

          left: BorderSide(color: AppColors.orange, width: 2),
        ),
      ),
    );
  }
}
