import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/clue_title.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/difficulty_badge.dart';
import 'package:app/widgets/evidence_board.dart';
import 'package:app/widgets/feedback.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

const _pad = EdgeInsets.all(AppSpace.lg);

class CaseScreen extends StatefulWidget {
  const CaseScreen({super.key});

  @override
  State<CaseScreen> createState() => _CaseScreenState();
}

class _CaseScreenState extends State<CaseScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final ok = await confirm(context,
            title: 'Tinggalkan kasus?',
            body: 'Progres investigasimu tidak akan disimpan.',
            okLabel: 'Tinggalkan');
        if (ok && context.mounted) Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 72,
          titleSpacing: 18,
          title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('CASE FILE  /  ${game.current.id.toUpperCase()}', style: AppText.mono.copyWith(color: AppColors.rust, fontSize: 8)),
            const SizedBox(height: 3),
            Text(game.current.title, style: AppText.title.copyWith(fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis),
            Text('${game.current.level.label.toUpperCase()}  ·  ${game.multiplayer ? 'ROOM ${game.room}' : 'SOLO INVESTIGATION'}', style: AppText.caption.copyWith(fontSize: 9)),
          ]),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.crimsonRed.withValues(alpha: .12),
                    border: Border.all(color: AppColors.crimsonRed.withValues(alpha: .45)),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text('ACTIVE', style: AppText.mono.copyWith(color: AppColors.errorText, fontSize: 8)),
                ),
              ),
            ),
          ],
          bottom: const PreferredSize(preferredSize: Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
        ),
        body: SafeArea(child: _ActiveGameTab(index: _tab)),
        bottomNavigationBar: _GameNavigation(selected: _tab, onSelected: (i) => setState(() => _tab = i)),
      ),
    );
  }
}

class _GameNavigation extends StatelessWidget {
  const _GameNavigation({required this.selected, required this.onSelected});
  final int selected;
  final ValueChanged<int> onSelected;
  static const _items = [
    (Icons.inventory_2_outlined, Icons.inventory_2_rounded, 'Bukti'),
    (Icons.record_voice_over_outlined, Icons.record_voice_over_rounded, 'Saksi'),
    (Icons.hub_outlined, Icons.hub_rounded, 'Papan'),
    (Icons.forum_outlined, Icons.forum_rounded, 'Tim'),
    (Icons.gavel_outlined, Icons.gavel_rounded, 'Putusan'),
  ];
  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(color: AppColors.panel, border: Border(top: BorderSide(color: AppColors.border))),
    child: SafeArea(top: false, child: Padding(
      padding: const EdgeInsets.fromLTRB(7, 8, 7, 5),
      child: Row(children: [
        for (var i = 0; i < _items.length; i++) Expanded(child: InkWell(
          onTap: () => onSelected(i), borderRadius: BorderRadius.circular(11),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(color: selected == i ? AppColors.detectiveGold.withValues(alpha: .11) : Colors.transparent,
              borderRadius: BorderRadius.circular(11)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(selected == i ? _items[i].$2 : _items[i].$1, size: 19,
                color: selected == i ? AppColors.detectiveGold : AppColors.muted),
              const SizedBox(height: 4),
              Text(_items[i].$3, style: TextStyle(fontSize: 9, fontWeight: selected == i ? FontWeight.w800 : FontWeight.w500,
                color: selected == i ? AppColors.detectiveGold : AppColors.muted)),
            ]),
          ),
        )),
      ]),
    )),
  );
}

class _ActiveGameTab extends StatelessWidget {
  const _ActiveGameTab({required this.index});
  final int index;
  @override
  Widget build(BuildContext context) => switch (index) {
    0 => ListenableBuilder(
        listenable: game.evidenceChanges,
        builder: (context, _) => const _BuktiTab(),
      ),
    1 => ListenableBuilder(
        listenable: game.witnessChanges,
        builder: (context, _) => const _SaksiTab(),
      ),
    2 => const _PapanTab(), // EvidenceBoard mendengarkan boardChanges secara mandiri.
    3 => ListenableBuilder(
        listenable: game.chatChanges,
        builder: (context, _) => const _TimTab(),
      ),
    _ => const _KesimpulanTab(), // Pilihan memakai ValueListenableBuilder per kelompok.
  };
}

class _TabIntro extends StatelessWidget {
  const _TabIntro({required this.kicker, required this.title, required this.subtitle});
  final String kicker, title, subtitle;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16, top: 3),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(kicker, style: AppText.mono.copyWith(color: AppColors.rust, fontSize: 8)),
      const SizedBox(height: 4),
      Text(title, style: AppText.h1),
      const SizedBox(height: 5),
      Text(subtitle, style: AppText.small),
    ]),
  );
}

class _QuestionHeading extends StatelessWidget {
  const _QuestionHeading({required this.number, required this.title, required this.note});
  final String number, title, note;
  @override
  Widget build(BuildContext context) => Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
    Container(width: 34, height: 34, alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.rust.withValues(alpha: .14), borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.rust.withValues(alpha: .38))),
      child: Text(number, style: AppText.mono.copyWith(color: AppColors.rust, fontSize: 9))),
    const SizedBox(width: 11),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: AppText.title),
      Text(note, style: AppText.caption),
    ])),
  ]);
}

class _BuktiTab extends StatelessWidget {
  const _BuktiTab();

  @override
  Widget build(BuildContext context) {
    final c = game.current;
    final f = game.found.length;
    return ListView(padding: _pad, children: [
      _TabIntro(kicker: 'EVIDENCE REGISTER', title: 'Barang bukti', subtitle: 'Setiap detail bisa mengubah arah penyelidikan.'),
      CaseCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Expanded(child: Text('EVIDENCE LOG', style: AppText.mono)),
          DifficultyBadge(c.level),
        ]),
        const Gap(AppSpace.md),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('$f', style: AppText.display.copyWith(fontSize: 34, color: AppColors.detectiveGold)),
          Padding(padding: const EdgeInsets.only(bottom: 6, left: 6), child: Text('/ ${c.clues.length} bukti ditemukan', style: AppText.small)),
        ]),
        const Gap(AppSpace.sm),
        ClipRRect(borderRadius: BorderRadius.circular(AppRadius.sm),
          child: LinearProgressIndicator(value: c.clues.isEmpty ? 0 : f / c.clues.length, minHeight: 6)),
      ])),
      const Gap(AppSpace.sm),
      for (final k in c.clues)
        if (game.found.contains(k.id))
          CaseCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClueTitle(k),
              Text(k.kind, style: AppText.caption),
              if (k.kind == 'Foto')
                Container(
                  height: 142,
                  margin: const EdgeInsets.symmetric(vertical: AppSpace.md),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.panel,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Stack(children: [
                    const Positioned.fill(child: CustomPaint(painter: _EvidencePhotoPainter())),
                    Positioned(left: 11, top: 10, child: Text('EXHIBIT  /  PHOTO RECORD',
                      style: AppText.mono.copyWith(fontSize: 7, color: AppColors.goldSoft))),
                    Positioned(right: 10, top: 9, child: Icon(Icons.center_focus_weak_rounded,
                      size: 17, color: AppColors.goldSoft.withValues(alpha: .8))),
                    Positioned(left: 11, bottom: 9, child: Text('FIELD CAPTURE  •  ORIGINAL FILE',
                      style: AppText.mono.copyWith(fontSize: 7, color: AppColors.muted))),
                    Positioned(right: 12, bottom: 8, child: Transform.rotate(angle: -.12, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(border: Border.all(color: AppColors.stringRed, width: 1), borderRadius: BorderRadius.circular(3)),
                      child: Text('REVIEW', style: AppText.mono.copyWith(color: AppColors.errorText, fontSize: 6.5)),
                    ))),
                  ]),
                ),
              const Gap(AppSpace.sm),
              Text(k.detail, style: AppText.body),
            ]),
          )
        else if (k.answer != null)
          _CodeCard(k),
      const CaseCard(
        locked: true,
        child: Row(children: [
          Icon(Icons.search_rounded, color: AppColors.muted),
          Gap(AppSpace.md),
          Expanded(
            child: Text('Masih ada bukti tersembunyi. Tanyai saksi di tab Saksi, atau pecahkan kode.',
                style: AppText.small),
          ),
        ]),
      ),
    ]);
  }
}

class _EvidencePhotoPainter extends CustomPainter {
  const _EvidencePhotoPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final bg = Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
      colors: [Color(0xFF39463F), Color(0xFF121A17)]).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);
    final dark = Paint()..color = const Color(0xFF0B100E).withValues(alpha: .8);
    final mid = Paint()..color = const Color(0xFF7D8877).withValues(alpha: .32);
    final light = Paint()..color = AppColors.detectiveGold.withValues(alpha: .55);
    final red = Paint()..color = AppColors.stringRed..style = PaintingStyle.stroke..strokeWidth = 1.6;
    // Room perspective and doorway.
    final wall = Path()..moveTo(w * .12, h * .25)..lineTo(w * .43, h * .25)..lineTo(w * .43, h * .79)..lineTo(w * .12, h * .79)..close();
    canvas.drawPath(wall, mid);
    canvas.drawRect(Rect.fromLTWH(w * .56, h * .24, w * .22, h * .55), dark);
    canvas.drawRect(Rect.fromLTWH(w * .585, h * .28, w * .17, h * .48), mid);
    // Desk and a small object under a narrow pool of light.
    canvas.drawRect(Rect.fromLTWH(w * .20, h * .66, w * .43, h * .055), dark);
    canvas.drawRect(Rect.fromLTWH(w * .25, h * .71, w * .035, h * .18), dark);
    canvas.drawRect(Rect.fromLTWH(w * .56, h * .71, w * .035, h * .18), dark);
    final beam = Path()..moveTo(w * .28, h * .31)..lineTo(w * .48, h * .31)..lineTo(w * .62, h * .66)..lineTo(w * .12, h * .66)..close();
    canvas.drawPath(beam, Paint()..color = AppColors.detectiveGold.withValues(alpha: .08));
    canvas.drawCircle(Offset(w * .43, h * .62), 8, light);
    canvas.drawCircle(Offset(w * .43, h * .62), 17, red);
    // Film grain / scan lines.
    final grain = Paint()..color = Colors.white.withValues(alpha: .045)..strokeWidth = .6;
    for (var y = 18.0; y < h - 14; y += 7) {
      canvas.drawLine(Offset(0, y), Offset(w, y), grain);
    }
  }
  @override
  bool shouldRepaint(covariant _EvidencePhotoPainter oldDelegate) => false;
}

class _CodeCard extends StatefulWidget {
  const _CodeCard(this.clue);
  final Clue clue;

  @override
  State<_CodeCard> createState() => _CodeCardState();
}

class _CodeCardState extends State<_CodeCard> {
  final _c = TextEditingController();
  String? _err;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _try() {
    if (game.tryCode(widget.clue.id, _c.text)) {
      showMsg(context, 'Kode terbuka. Bukti baru ditambahkan.');
    } else {
      setState(() => _err = 'Belum tepat. Coba geser huruf lagi.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.clue;
    return CaseCard(
      locked: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClueTitle(k),
        const Gap(AppSpace.sm),
        Text('Kode: ${k.cipher}', style: AppText.title.copyWith(letterSpacing: 3)),
        Text('Petunjuk: ${k.hint}', style: AppText.small),
        const Gap(AppSpace.lg),
        CustomTextField(
          controller: _c,
          label: 'Hasil dekode',
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _try(),
          errorText: _err,
        ),
        const Gap(AppSpace.md),
        PrimaryButton(label: 'Buka kode', icon: Icons.lock_open_rounded, onPressed: _try),
      ]),
    );
  }
}

class _SaksiTab extends StatelessWidget {
  const _SaksiTab();

  @override
  Widget build(BuildContext context) {
    final c = game.current;
    return ListView(padding: _pad, children: [
      _TabIntro(kicker: 'WITNESS INTERVIEWS', title: 'Ruang saksi', subtitle: 'Dengarkan cerita mereka. Perhatikan bagian yang tidak cocok.'),
      for (var i = 0; i < c.witnesses.length; i++)
        CaseCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.record_voice_over, color: AppColors.detectiveGold),
              const Gap(AppSpace.sm),
              Expanded(child: Text(c.witnesses[i].name, style: AppText.title)),
            ]),
            const Gap(AppSpace.md),
            if (game.asked.contains(i)) ...[
              Text(c.witnesses[i].statement, style: AppText.body),
              const Gap(AppSpace.md),
              Text('Bukti baru: ${c.clue(c.witnesses[i].unlockClue).title}', style: AppText.label),
            ] else ...[
              const Text('Belum ditanyai.', style: AppText.small),
              const Gap(AppSpace.md),
              PrimaryButton(
                label: 'Tanyai ${c.witnesses[i].name.split(', ').first}',
                icon: Icons.question_answer_rounded,
                onPressed: () {
                  game.ask(i);
                  showMsg(context, 'Bukti baru: ${c.clue(c.witnesses[i].unlockClue).title}');
                },
              ),
            ],
          ]),
        ),
    ]);
  }
}

class _PapanTab extends StatelessWidget {
  const _PapanTab();

  void _link(BuildContext context) {
    final err = game.link();
    showMsg(context, err ?? 'Hubungan ditemukan. Tali merah terpasang.', error: err != null);
  }

  void _insights(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.panelRaised,
      builder: (_) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(AppSpace.xl, 0, AppSpace.xl, AppSpace.xl),
          children: [
            const Text('Temuan hubungan', style: AppText.h1),
            const Gap(AppSpace.md),
            if (game.insights.isEmpty)
              const Text('Belum ada. Pilih dua kartu di papan lalu tekan Hubungkan.', style: AppText.small),
            for (final t in game.insights)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.md),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.link_rounded, color: AppColors.stringRed),
                  const Gap(AppSpace.sm),
                  Expanded(child: Text(t, style: AppText.body)),
                ]),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.md, AppSpace.lg, AppSpace.sm),
        child: _TabIntro(kicker: 'CONNECTION WALL', title: 'Papan investigasi', subtitle: 'Geser berkas. Pilih dua petunjuk untuk menguji keterkaitannya.'),
      ),
      const Expanded(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: AppSpace.lg), child: EvidenceBoard()),
      ),
      Padding(
        padding: _pad,
        child: ListenableBuilder(
          listenable: game.boardChanges,
          builder: (context, _) {
            final selected = game.picks.length;
            return Row(children: [
              Expanded(child: PrimaryButton(
                label: 'Hubungkan ($selected/2)', icon: Icons.link_rounded,
                onPressed: selected == 2 ? () => _link(context) : null,
              )),
              const Gap(AppSpace.sm),
              OutlinedButton.icon(onPressed: () => _insights(context),
                icon: const Icon(Icons.list_alt_rounded), label: Text('Temuan (${game.insights.length})')),
            ]);
          },
        ),
      ),
    ]);
  }
}

class _TimTab extends StatefulWidget {
  const _TimTab();

  @override
  State<_TimTab> createState() => _TimTabState();
}

class _TimTabState extends State<_TimTab> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _send() {
    final t = _c.text.trim();
    if (t.isEmpty) return;
    _c.clear();
    game.send(t);
  }

  @override
  Widget build(BuildContext context) {
    if (!game.multiplayer) {
      return ListView(padding: _pad, children: const [
        CaseCard(
          locked: true,
          child: Text('Chat tim tersedia di mode multiplayer. Buat atau gabung ruangan dari beranda.',
              style: AppText.small),
        ),
      ]);
    }
    return Column(children: [
      const Padding(padding: EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.lg, AppSpace.lg, AppSpace.xs),
        child: _TabIntro(kicker: 'FIELD COMMUNICATION', title: 'Catatan tim', subtitle: 'Bagikan temuan dan susun teori bersama.')),
      Expanded(
        child: game.chat.isEmpty
            ? const Center(child: Text('Belum ada pesan. Bagikan temuanmu ke tim.', style: AppText.small))
            : ListView(padding: _pad, children: [
                for (final m in game.chat)
                  Align(
                    alignment: m.name == game.name ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: AppSpace.xs),
                      padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg, vertical: AppSpace.md),
                      constraints: const BoxConstraints(maxWidth: 300),
                      decoration: BoxDecoration(
                        color: m.name == game.name ? AppColors.detectiveGold : AppColors.panelRaised,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(m.name,
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: m.name == game.name ? AppColors.midnightNavy : AppColors.detectiveGold)),
                        Text(m.text,
                            style: TextStyle(
                                fontSize: 16,
                                color: m.name == game.name ? AppColors.midnightNavy : AppColors.mistWhite)),
                      ]),
                    ),
                  ),
              ]),
      ),
      Padding(
        padding: const EdgeInsets.all(AppSpace.md),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: CustomTextField(
              controller: _c,
              label: 'Pesan untuk tim',
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
            ),
          ),
          const Gap(AppSpace.sm),
          IconButton.filled(
            style: IconButton.styleFrom(
                backgroundColor: AppColors.detectiveGold,
                foregroundColor: AppColors.midnightNavy,
                minimumSize: const Size(56, 56)),
            onPressed: _send,
            icon: const Icon(Icons.send_rounded),
            tooltip: 'Kirim pesan',
          ),
        ]),
      ),
    ]);
  }
}

class _KesimpulanTab extends StatefulWidget {
  const _KesimpulanTab();

  @override
  State<_KesimpulanTab> createState() => _KesimpulanTabState();
}

class _KesimpulanTabState extends State<_KesimpulanTab> {
  String? _err;
  bool _submitting = false;

  Widget _choice(String label, bool on, VoidCallback tap, int index) => Padding(
    padding: const EdgeInsets.only(top: 7),
    child: Material(
      color: on ? AppColors.detectiveGold.withValues(alpha: .10) : AppColors.midnightNavy.withValues(alpha: .35),
      borderRadius: BorderRadius.circular(11),
      child: InkWell(onTap: tap, borderRadius: BorderRadius.circular(11), child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(11),
          border: Border.all(color: on ? AppColors.detectiveGold.withValues(alpha: .72) : AppColors.border)),
        child: Row(children: [
          Container(width: 27, height: 27, alignment: Alignment.center,
            decoration: BoxDecoration(color: on ? AppColors.detectiveGold : AppColors.panelHighlight,
              borderRadius: BorderRadius.circular(7)),
            child: Text('${index + 1}'.padLeft(2, '0'), style: TextStyle(fontFamily: 'monospace', fontSize: 9,
              fontWeight: FontWeight.w800, color: on ? AppColors.ink : AppColors.muted))),
          const SizedBox(width: 11),
          Expanded(child: Text(label, style: AppText.body.copyWith(fontSize: 13, fontWeight: on ? FontWeight.w700 : FontWeight.w500))),
          Icon(on ? Icons.check_circle_rounded : Icons.circle_outlined, size: 19,
            color: on ? AppColors.detectiveGold : AppColors.borderStrong),
        ]),
      )),
    ),
  );

  Future<void> _submit() async {
    if (_submitting) return;
    if (game.suspect == null || game.motif == null || game.evidence.isEmpty) {
      setState(() => _err = 'Pilih pelaku, motif, dan minimal satu bukti.');
      return;
    }
    final ok = await confirm(context,
        title: 'Kirim kesimpulan?',
        body: 'Jawaban tidak dapat diubah setelah dikirim.',
        okLabel: 'Kirim');
    if (!ok || !mounted) return;
    setState(() {
      _err = null;
      _submitting = true;
    });
    final submitted = game.submit();
    if (!submitted) {
      if (mounted) setState(() => _submitting = false);
      return;
    }
    if (mounted) Navigator.pushNamed(context, AppRouter.result);
  }

  @override
  Widget build(BuildContext context) {
    final c = game.current;
    return ListView(padding: _pad, children: [
      const _TabIntro(kicker: 'FINAL DEDUCTION', title: 'Tarik kesimpulan', subtitle: 'Satukan semua temuan. Pastikan setiap pilihan punya alasan.'),
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _QuestionHeading(number: '01', title: 'Siapa pelakunya?', note: 'Pilih satu tersangka'),
          ValueListenableBuilder<String?>(
            valueListenable: game.suspectSelection,
            builder: (context, selected, _) => Column(
              children: [
                for (final e in c.suspects.entries)
                  _choice(e.value, selected == e.key, () => game.choose(s: e.key), c.suspects.keys.toList().indexOf(e.key)),
              ],
            ),
          ),
        ]),
      ),
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _QuestionHeading(number: '02', title: 'Apa motifnya?', note: 'Tentukan alasan di balik kejadian'),
          ValueListenableBuilder<String?>(
            valueListenable: game.motifSelection,
            builder: (context, selected, _) => Column(
              children: [
                for (final e in c.motifs.entries)
                  _choice(e.value, selected == e.key, () => game.choose(m: e.key), c.motifs.keys.toList().indexOf(e.key)),
              ],
            ),
          ),
        ]),
      ),
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const _QuestionHeading(number: '03', title: 'Bukti pendukung', note: 'Tandai bukti yang memperkuat teorimu'),
          Column(
            children: [
              for (final id in game.found)
                ValueListenableBuilder<bool>(
                  valueListenable: game.evidenceSelection(id),
                  builder: (context, selected, _) => Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Material(color: selected ? AppColors.detectiveGold.withValues(alpha: .08) : Colors.transparent,
                      borderRadius: BorderRadius.circular(9), child: InkWell(
                        onTap: () => game.toggleEvidence(id), borderRadius: BorderRadius.circular(9),
                        child: Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                          decoration: BoxDecoration(border: Border.all(color: selected ? AppColors.detectiveGold.withValues(alpha: .55) : AppColors.border),
                            borderRadius: BorderRadius.circular(9)),
                          child: Row(children: [
                            Icon(selected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                              color: selected ? AppColors.detectiveGold : AppColors.borderStrong, size: 20),
                            const SizedBox(width: 10),
                            Expanded(child: Text(c.clue(id).title, style: AppText.body.copyWith(fontSize: 12.5))),
                            Text(c.clue(id).kind.toUpperCase(), style: AppText.mono.copyWith(fontSize: 7, color: AppColors.muted)),
                          ]),
                        ),
                      )),
                  ),
                ),
            ],
          ),
        ]),
      ),
      PrimaryButton(
        label: _submitting ? 'Mengirim kesimpulan...' : 'Kirim kesimpulan',
        icon: Icons.gavel_rounded,
        onPressed: _submitting ? null : _submit,
      ),
      if (_err != null)
        Padding(padding: const EdgeInsets.only(top: AppSpace.sm), child: Text(_err!, style: AppText.error)),
    ]);
  }
}
