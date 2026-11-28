import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/difficulty_badge.dart';
import 'package:app/widgets/noir_artwork.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _room = TextEditingController();
  String? _roomError;
  Difficulty? _filter;

  @override
  void dispose() {
    _room.dispose();
    super.dispose();
  }

  void _join() {
    if (game.joinRoom(_room.text)) {
      setState(() => _roomError = null);
      Navigator.pushNamed(context, AppRouter.lobby);
    } else {
      setState(() => _roomError = 'Gunakan format MC- diikuti 4 angka.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final shown = allCases.where((c) => _filter == null || c.level == _filter).toList(growable: false);
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFF19221F), AppColors.midnightNavy], stops: [0, .38]),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListenableBuilder(
                listenable: game,
                builder: (context, _) => ListView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 44),
                  children: [
                    _TopBar(onLogout: () {
                      auth.logout();
                      Navigator.pushNamedAndRemoveUntil(context, AppRouter.login2, (_) => false);
                    }),
                    const SizedBox(height: 22),
                    _HeroPanel(solved: game.solvedIds.length, total: allCases.length),
                    const SizedBox(height: 17),
                    _ProgressStrip(solved: game.solvedIds.length, total: allCases.length, score: game.totalScore),
                    const SizedBox(height: 28),
                    _ArchiveHeading(count: shown.length),
                    const SizedBox(height: 14),
                    _FilterRow(filter: _filter, onChanged: (v) => setState(() => _filter = v)),
                    const SizedBox(height: 14),
                    for (var i = 0; i < shown.length; i++) _CaseTile(shown[i], index: i),
                    const SizedBox(height: 8),
                    _CoopPanel(controller: _room, error: _roomError, onJoin: _join),
                    const SizedBox(height: 24),
                    Center(child: Text('MINDCASE  /  EVERY DETAIL HAS A STORY',
                      style: AppText.mono.copyWith(color: AppColors.muted, fontSize: 8.5))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onLogout});
  final VoidCallback onLogout;
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(
      width: 42, height: 42,
      decoration: BoxDecoration(color: AppColors.detectiveGold, borderRadius: BorderRadius.circular(13)),
      child: const Icon(Icons.fingerprint_rounded, color: AppColors.ink, size: 27),
    ),
    const SizedBox(width: 11),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('MINDCASE', style: AppText.title.copyWith(letterSpacing: 2.1, fontSize: 14)),
      Text('PRIVATE INVESTIGATION OFFICE', style: AppText.mono.copyWith(fontSize: 7.5, color: AppColors.muted)),
    ])),
    Container(
      decoration: BoxDecoration(color: AppColors.panel, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: IconButton(onPressed: onLogout, tooltip: 'Keluar', icon: const Icon(Icons.logout_rounded, size: 18, color: AppColors.muted)),
    ),
  ]);
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.solved, required this.total});
  final int solved, total;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: Container(
      constraints: const BoxConstraints(minHeight: 270),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [Color(0xFF3A4840), Color(0xFF202B27), Color(0xFF141C1A)]),
        border: Border.all(color: AppColors.detectiveGold.withValues(alpha: .36)),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [BoxShadow(color: AppColors.shadow, blurRadius: 22, offset: Offset(0, 12))],
      ),
      child: Stack(children: [
        const Positioned(right: -5, bottom: -4, width: 218, height: 228, child: NoirArtwork(opacity: .88)),
        Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight,
            colors: [AppColors.heroBottom.withValues(alpha: .02), AppColors.heroBottom.withValues(alpha: .28), Colors.transparent]),
        ))),
        Padding(
          padding: const EdgeInsets.fromLTRB(21, 20, 18, 19),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              _Stamp(label: 'FIELD NOTES  /  01'),
              const Spacer(),
              const Icon(Icons.nights_stay_outlined, color: AppColors.goldSoft, size: 19),
            ]),
            const SizedBox(height: 27),
            SizedBox(width: 245, child: Text('Kebenaran\nbersembunyi\ndi detail kecil.', style: AppText.display.copyWith(fontSize: 34))),
            const SizedBox(height: 10),
            SizedBox(width: 230, child: Text('Baca petunjuknya. Pertanyakan alibinya. Susun ceritanya.',
              style: AppText.small.copyWith(color: const Color(0xFFD1C8B7), fontSize: 11.5))),
            const SizedBox(height: 23),
            Row(children: [
              const Icon(Icons.circle, size: 6, color: AppColors.successText),
              const SizedBox(width: 7),
              Text('$solved / $total FILES CLOSED', style: AppText.mono.copyWith(fontSize: 8.5)),
            ]),
            const SizedBox(height: 8),
            SizedBox(width: 190, child: ClipRRect(borderRadius: BorderRadius.circular(5), child: LinearProgressIndicator(
              value: total == 0 ? 0 : solved / total, minHeight: 3,
              backgroundColor: Colors.white.withValues(alpha: .13), color: AppColors.detectiveGold,
            ))),
          ]),
        ),
        Positioned(right: 15, top: 15, child: Transform.rotate(angle: .12, child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
          decoration: BoxDecoration(border: Border.all(color: AppColors.stringRed.withValues(alpha: .75), width: 1.3),
            borderRadius: BorderRadius.circular(5), color: AppColors.crimsonRed.withValues(alpha: .12)),
          child: Text('CONFIDENTIAL', style: AppText.mono.copyWith(color: const Color(0xFFE58D7F), fontSize: 7)),
        ))),
      ]),
    ),
  );
}

class _Stamp extends StatelessWidget {
  const _Stamp({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
    decoration: BoxDecoration(color: AppColors.detectiveGold.withValues(alpha: .12),
      border: Border.all(color: AppColors.detectiveGold.withValues(alpha: .38)), borderRadius: BorderRadius.circular(5)),
    child: Text(label, style: AppText.mono.copyWith(fontSize: 7.5)),
  );
}

class _ProgressStrip extends StatelessWidget {
  const _ProgressStrip({required this.solved, required this.total, required this.score});
  final int solved, total, score;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 13),
    decoration: const BoxDecoration(border: Border.symmetric(horizontal: BorderSide(color: AppColors.border))),
    child: Row(children: [
      Expanded(child: _Metric(value: '$solved/$total', label: 'CASES CLOSED', icon: Icons.folder_special_outlined)),
      Container(width: 1, height: 35, color: AppColors.border),
      Expanded(child: _Metric(value: '$score', label: 'TOTAL POINTS', icon: Icons.workspace_premium_outlined)),
      Container(width: 1, height: 35, color: AppColors.border),
      const Expanded(child: _Metric(value: '24/7', label: 'ON THE CASE', icon: Icons.access_time_rounded)),
    ]),
  );
}

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label, required this.icon});
  final String value, label;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.center, children: [
    Icon(icon, size: 17, color: AppColors.detectiveGold),
    const SizedBox(width: 7),
    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(value, style: AppText.title.copyWith(fontSize: 15)),
      Text(label, style: AppText.mono.copyWith(fontSize: 7, color: AppColors.muted)),
    ]),
  ]);
}

class _ArchiveHeading extends StatelessWidget {
  const _ArchiveHeading({required this.count});
  final int count;
  @override
  Widget build(BuildContext context) => Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('THE ARCHIVE', style: AppText.mono.copyWith(color: AppColors.rust)),
      const SizedBox(height: 5),
      Text('Berkas investigasi', style: AppText.h1),
    ])),
    Text('$count FILES', style: AppText.mono.copyWith(color: AppColors.muted)),
  ]);
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.filter, required this.onChanged});
  final Difficulty? filter;
  final ValueChanged<Difficulty?> onChanged;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(children: [
      _FilterPill(label: 'Semua', selected: filter == null, onTap: () => onChanged(null)),
      for (final d in Difficulty.values)
        _FilterPill(label: d.label, selected: filter == d, onTap: () => onChanged(d)),
    ]),
  );
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({required this.label, required this.selected, required this.onTap});
  final String label; final bool selected; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 7),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(30), child: AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(color: selected ? AppColors.detectiveGold : AppColors.panel,
        borderRadius: BorderRadius.circular(30), border: Border.all(color: selected ? AppColors.detectiveGold : AppColors.border)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
        color: selected ? AppColors.ink : AppColors.muted)),
    )),
  );
}

class _CaseTile extends StatelessWidget {
  const _CaseTile(this.c, {required this.index});
  final CaseFile c; final int index;
  @override
  Widget build(BuildContext context) {
    final solved = game.solvedIds.contains(c.id);
    final best = game.best[c.id];
    final accent = levelColor(c.level);
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => openCaseSheet(context, c),
          borderRadius: BorderRadius.circular(15),
          child: Ink(
            decoration: BoxDecoration(
              gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppColors.panelRaised, AppColors.panel]),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.border),
            ),
            child: Padding(
              padding: const EdgeInsets.all(11),
              child: Row(children: [
                _CaseCover(icon: c.icon, number: index + 1, accent: accent, solved: solved),
                const SizedBox(width: 13),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text('FILE  ${c.id.toUpperCase()}', style: AppText.mono.copyWith(fontSize: 8, color: AppColors.rust))),
                    if (solved) const Icon(Icons.verified_rounded, size: 15, color: AppColors.successText),
                  ]),
                  const SizedBox(height: 5),
                  Text(c.title, style: AppText.title.copyWith(fontSize: 15), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(children: [const Icon(Icons.place_outlined, size: 12, color: AppColors.muted),
                    const SizedBox(width: 3), Expanded(child: Text(c.place, style: AppText.caption, maxLines: 1, overflow: TextOverflow.ellipsis))]),
                  const SizedBox(height: 8),
                  Row(children: [
                    DifficultyBadge(c.level),
                    const SizedBox(width: 8),
                    Text(solved ? 'CLOSED' : best != null ? 'BEST $best' : '${c.minutes} MIN',
                      style: AppText.mono.copyWith(fontSize: 7.5, color: solved ? AppColors.successText : AppColors.muted)),
                  ]),
                ])),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_ios_rounded, size: 13, color: AppColors.muted),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _CaseCover extends StatelessWidget {
  const _CaseCover({required this.icon, required this.number, required this.accent, required this.solved});
  final IconData icon; final int number; final Color accent; final bool solved;
  @override
  Widget build(BuildContext context) => Container(
    width: 78, height: 102,
    decoration: BoxDecoration(
      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [accent.withValues(alpha: .25), const Color(0xFF111816)]),
      borderRadius: BorderRadius.circular(9),
      border: Border.all(color: accent.withValues(alpha: .42)),
    ),
    child: Stack(children: [
      Positioned(right: 5, top: 4, child: Text(number.toString().padLeft(2, '0'),
        style: TextStyle(fontFamily: 'serif', fontSize: 25, fontWeight: FontWeight.w700, color: accent.withValues(alpha: .28)))),
      Center(child: Icon(icon, size: 34, color: accent)),
      Positioned(left: 7, right: 7, bottom: 7, child: Container(height: 2, color: accent.withValues(alpha: .65))),
      if (solved) const Positioned(right: 5, bottom: 5, child: Icon(Icons.check_circle, size: 13, color: AppColors.successText)),
    ]),
  );
}

class _CoopPanel extends StatelessWidget {
  const _CoopPanel({required this.controller, required this.error, required this.onJoin});
  final TextEditingController controller; final String? error; final VoidCallback onJoin;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: AppColors.panel, borderRadius: BorderRadius.circular(15),
      border: Border.all(color: AppColors.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.rust.withValues(alpha: .16), borderRadius: BorderRadius.circular(10)),
          child: const Icon(Icons.groups_2_outlined, color: AppColors.rust, size: 19)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('INVESTIGATION UNIT', style: AppText.mono.copyWith(fontSize: 8)),
          Text('Gabung dengan rekan', style: AppText.title.copyWith(fontSize: 14)),
        ])),
        Text('CO-OP', style: AppText.mono.copyWith(color: AppColors.rust)),
      ]),
      const SizedBox(height: 12),
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: CustomTextField(controller: controller, label: 'Kode ruang', hint: 'MC-4821',
          textInputAction: TextInputAction.go, onSubmitted: (_) => onJoin(), errorText: error)),
        const SizedBox(width: 8),
        SizedBox(height: 56, child: FilledButton(onPressed: onJoin, child: const Text('Gabung'))),
      ]),
    ]),
  );
}

void openCaseSheet(BuildContext context, CaseFile c) {
  showModalBottomSheet<void>(
    context: context, isScrollControlled: true, showDragHandle: true,
    backgroundColor: AppColors.panelRaised,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
    builder: (sheet) => SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 26),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Text('CONFIDENTIAL DOSSIER', style: AppText.mono.copyWith(color: AppColors.rust)), const Spacer(), DifficultyBadge(c.level)]),
        const SizedBox(height: 17),
        Container(height: 145, width: double.infinity, decoration: BoxDecoration(
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF445148), Color(0xFF17211D)]),
          borderRadius: BorderRadius.circular(13), border: Border.all(color: AppColors.border)),
          child: Stack(children: [
            Positioned(right: 10, top: -10, child: Icon(c.icon, size: 145, color: AppColors.detectiveGold.withValues(alpha: .15))),
            Positioned(left: 17, top: 15, child: Text('CASE FILE / ${c.id.toUpperCase()}', style: AppText.mono)),
            Positioned(left: 17, bottom: 16, child: Text('EVIDENCE • WITNESSES • MOTIVE', style: AppText.mono.copyWith(color: AppColors.muted, fontSize: 8))),
            Positioned(right: 18, bottom: 14, child: Transform.rotate(angle: -.13, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(border: Border.all(color: AppColors.stringRed, width: 1.3), borderRadius: BorderRadius.circular(4)),
              child: Text('OPEN FILE', style: AppText.mono.copyWith(color: AppColors.errorText, fontSize: 8)),
            ))),
          ])),
        const SizedBox(height: 17),
        Text(c.title, style: AppText.h1),
        const SizedBox(height: 4),
        Row(children: [const Icon(Icons.place_outlined, size: 14, color: AppColors.muted), const SizedBox(width: 4), Text(c.place, style: AppText.small)]),
        const SizedBox(height: 13),
        Text(c.intro, style: AppText.body),
        const SizedBox(height: 15),
        Container(padding: const EdgeInsets.symmetric(vertical: 12), decoration: const BoxDecoration(
          border: Border.symmetric(horizontal: BorderSide(color: AppColors.border))),
          child: Row(children: [
            _DossierMetric(value: '${c.suspects.length}', label: 'SUSPECTS'),
            _DossierMetric(value: '${c.clues.length}', label: 'CLUES'),
            _DossierMetric(value: '${c.minutes}m', label: 'EST. TIME'),
          ])),
        if (game.best[c.id] != null) ...[
          const SizedBox(height: 12),
          Text('BEST RESULT  ${game.best[c.id]} / 100', style: AppText.label),
        ],
        const SizedBox(height: 20),
        PrimaryButton(label: 'Mulai investigasi', icon: Icons.search_rounded, onPressed: () {
          game.selectCase(c); game.room = ''; game.start(); Navigator.pop(sheet); Navigator.pushNamed(context, AppRouter.play);
        }),
        const SizedBox(height: 9),
        SecondaryButton(label: 'Buat ruang co-op', icon: Icons.group_add_rounded, onPressed: () {
          game.selectCase(c); game.createRoom(); Navigator.pop(sheet); Navigator.pushNamed(context, AppRouter.lobby);
        }),
      ]),
    )),
  );
}

class _DossierMetric extends StatelessWidget {
  const _DossierMetric({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Expanded(child: Column(children: [
    Text(value, style: AppText.h2.copyWith(color: AppColors.detectiveGold)),
    Text(label, style: AppText.mono.copyWith(fontSize: 7, color: AppColors.muted)),
  ]));
}
