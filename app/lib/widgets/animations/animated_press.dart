import 'package:flutter/material.dart';

class AnimatedPress extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const AnimatedPress({super.key, required this.child, this.onTap});

  @override
  State<AnimatedPress> createState() => _AnimatedPressState();
}

class _AnimatedPressState extends State<AnimatedPress> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    final enabled = widget.onTap != null;

    double scale = 1;

    if (enabled && !reduceMotion) {
      if (_pressed) {
        scale = 0.97;
      } else if (_hovered) {
        scale = 1.015;
      }
    }

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,

      onEnter: (_) {
        if (enabled) {
          setState(() {
            _hovered = true;
          });
        }
      },

      onExit: (_) {
        setState(() {
          _hovered = false;
          _pressed = false;
        });
      },

      child: AnimatedScale(
        scale: scale,

        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 150),

        curve: Curves.easeOutCubic,

        child: Material(
          color: Colors.transparent,

          child: InkWell(
            borderRadius: BorderRadius.circular(16),

            onTap: widget.onTap,

            onHighlightChanged: (value) {
              setState(() {
                _pressed = value;
              });
            },

            child: widget.child,
          ),
        ),
      ),
    );
  }
}
