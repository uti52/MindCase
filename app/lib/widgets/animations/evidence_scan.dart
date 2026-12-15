import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class EvidenceScan extends StatefulWidget {
  final Widget child;
  final double height;
  final bool scanning;

  const EvidenceScan({
    super.key,
    required this.child,
    this.height = 220,
    this.scanning = false,
  });

  @override
  State<EvidenceScan> createState() => _EvidenceScanState();
}

class _EvidenceScanState extends State<EvidenceScan>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  void _updateAnimation() {
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    if (widget.scanning && !reduceMotion) {
      if (!_controller.isAnimating) {
        _controller.repeat(reverse: true);
      }
    } else {
      _controller.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateAnimation();
  }

  @override
  void didUpdateWidget(covariant EvidenceScan oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.scanning != widget.scanning) {
      _updateAnimation();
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
      width: double.infinity,
      height: widget.height,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),

        child: Stack(
          fit: StackFit.expand,

          children: [
            widget.child,

            if (widget.scanning)
              IgnorePointer(
                child: Container(color: AppColors.navy.withValues(alpha: 0.10)),
              ),

            if (widget.scanning)
              AnimatedBuilder(
                animation: _controller,

                builder: (context, child) {
                  return Positioned(
                    left: 6,
                    right: 6,

                    top: _controller.value * (widget.height - 3),

                    child: IgnorePointer(
                      child: Container(
                        height: 3,

                        decoration: BoxDecoration(
                          color: AppColors.orange,

                          boxShadow: [
                            BoxShadow(
                              color: AppColors.orange.withValues(alpha: 0.65),

                              blurRadius: 16,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),

                  border: Border.all(
                    color: widget.scanning
                        ? AppColors.orange
                        : AppColors.border,

                    width: widget.scanning ? 2 : 1,
                  ),
                ),
              ),
            ),

            if (widget.scanning)
              const Positioned(top: 12, right: 12, child: EvidenceScanLabel()),
          ],
        ),
      ),
    );
  }
}

class EvidenceScanLabel extends StatelessWidget {
  const EvidenceScanLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        color: AppColors.navy,

        borderRadius: BorderRadius.circular(6),

        border: Border.all(color: AppColors.orange),
      ),

      child: const Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(
            Icons.document_scanner_outlined,
            color: AppColors.orange,
            size: 13,
          ),

          SizedBox(width: 6),

          Text(
            'SCANNING',

            style: TextStyle(
              fontFamily: 'Courier Prime',
              fontSize: 10,
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
