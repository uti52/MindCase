import 'package:flutter/material.dart';

import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/theme/app_spacing.dart';
import 'package:app/core/theme/app_typography.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/clue_title.dart';

const _cardW = 112.0, _cardH = 88.0, _header = 64.0;

/// Papan bukti: foto tersangka di atas, kartu bukti yang bisa digeser, dan
/// tali merah untuk setiap hubungan yang sudah terbukti. Ketuk dua kartu
/// untuk memilihnya, lalu tekan Hubungkan di bawah papan.
class EvidenceBoard extends StatelessWidget {
  const EvidenceBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: game.boardChanges,
      builder: (context, _) {
        final c = game.current;
        return LayoutBuilder(
          builder: (context, box) {
            final w = box.maxWidth, h = box.maxHeight;
            final aw = (w - _cardW).clamp(1.0, double.infinity);
            final ah = (h - _header - _cardH - 16).clamp(1.0, double.infinity);
            Offset pos(String id) {
              final f = game.boardPos(id);
              return Offset(f.dx * aw, _header + 8 + f.dy * ah);
            }

            const pin = Offset(_cardW / 2, 8);
            final strings = [
              for (final p in game.pairs)
                if (game.found.contains(p[0]) && game.found.contains(p[1]))
                  _Str(pos(p[0]) + pin, pos(p[1]) + pin),
            ];

            return RepaintBoundary(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: const _BoardBackgroundPainter(),
                        foregroundPainter: _BoardPainter(strings),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: _header,
                      child: Row(
                        children: [
                          for (final s in c.suspects.values)
                            Expanded(child: _Suspect(s)),
                        ],
                      ),
                    ),
                    for (final id in game.found)
                      Positioned(
                        left: pos(id).dx,
                        top: pos(id).dy,
                        width: _cardW,
                        height: _cardH,
                        child: _PinnedCard(
                          clue: c.clue(id),
                          selected: game.picks.contains(id),
                          onTap: () => game.togglePick(id),
                          onDrag: (d) =>
                              game.moveCard(id, d.dx / aw, d.dy / ah),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _Suspect extends StatelessWidget {
  const _Suspect(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final parts = text.split(', ');
    return Container(
      margin: const EdgeInsets.all(AppSpace.xs),
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
      decoration: BoxDecoration(
        color: AppColors.panelRaised,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            parts.first,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.mistWhite,
            ),
          ),
          if (parts.length > 1)
            Text(
              parts.last,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppText.caption.copyWith(fontSize: 12),
            ),
        ],
      ),
    );
  }
}

class _PinnedCard extends StatelessWidget {
  const _PinnedCard({
    required this.clue,
    required this.selected,
    required this.onTap,
    required this.onDrag,
  });

  final Clue clue;
  final bool selected;
  final VoidCallback onTap;
  final ValueChanged<Offset> onDrag;

  @override
  Widget build(BuildContext context) {
    final tilt =
        ((clue.id.codeUnits.fold<int>(0, (a, b) => a + b) % 7) - 3) * 0.012;
    return Transform.rotate(
      angle: tilt,
      child: Semantics(
        button: true,
        selected: selected,
        label: '${clue.title}, ${clue.kind}',
        child: GestureDetector(
          onTap: onTap,
          onPanUpdate: (d) => onDrag(d.delta),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.sm,
                  AppSpace.lg,
                  AppSpace.sm,
                  AppSpace.sm,
                ),
                decoration: BoxDecoration(
                  color: AppColors.mistWhite,
                  borderRadius: BorderRadius.circular(AppRadius.sm - 2),
                  border: Border.all(
                    color: selected
                        ? AppColors.detectiveGold
                        : Colors.transparent,
                    width: 3,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.boardShadow,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          kindIcon(clue.kind),
                          size: 18,
                          color: AppColors.slateBlue,
                        ),
                        const Gap(AppSpace.xs),
                        Text(
                          clue.kind,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.slateBlue,
                          ),
                        ),
                      ],
                    ),
                    const Gap(AppSpace.xs),
                    Expanded(
                      child: Text(
                        clue.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: AppColors.midnightNavy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 2,
                left: _cardW / 2 - 6,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.detectiveGold,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.midnightNavy,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Str {
  const _Str(this.a, this.b);
  final Offset a, b;
}

class _BoardBackgroundPainter extends CustomPainter {
  const _BoardBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.slateBlue);
    final dot = Paint()..color = AppColors.boardDot;
    for (var x = 12.0; x < size.width; x += 24) {
      for (var y = 12.0; y < size.height; y += 24) {
        canvas.drawCircle(Offset(x, y), 1.4, dot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BoardBackgroundPainter oldDelegate) => false;
}

class _BoardPainter extends CustomPainter {
  _BoardPainter(this.strings);
  final List<_Str> strings;

  @override
  void paint(Canvas canvas, Size size) {
    final shadow = Paint()
      ..color = AppColors.boardShadow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final line = Paint()
      ..color = AppColors.stringRed
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (final s in strings) {
      Path p(double dy) => Path()
        ..moveTo(s.a.dx, s.a.dy + dy)
        ..quadraticBezierTo(
          (s.a.dx + s.b.dx) / 2,
          (s.a.dy + s.b.dy) / 2 + 24 + dy,
          s.b.dx,
          s.b.dy + dy,
        );
      canvas.drawPath(p(2), shadow);
      canvas.drawPath(p(0), line);
    }
  }

  @override
  bool shouldRepaint(covariant _BoardPainter old) {
    if (old.strings.length != strings.length) return true;
    for (var i = 0; i < strings.length; i++) {
      final a = old.strings[i], b = strings[i];
      if (a.a != b.a || a.b != b.b) return true;
    }
    return false;
  }
}
