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
      child: ListenableBuilder(
        listenable: game,
        builder: (context, _) {
          final c = game.current;
          final body = switch (_tab) {
            0 => const _BuktiTab(),
            1 => const _SaksiTab(),
            2 => const _PapanTab(),
            3 => const _TimTab(),
            _ => const _KesimpulanTab(),
          };
          return Scaffold(
            appBar: AppBar(
              title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c.title, style: AppText.title),
                Text(
                  '${c.level.label} · ${game.multiplayer ? 'Ruangan ${game.room}' : 'Mode solo'}',
                  style: AppText.caption,
                ),
              ]),
            ),
            body: SafeArea(child: body),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.folder_open), label: 'Bukti'),
                NavigationDestination(icon: Icon(Icons.record_voice_over), label: 'Saksi'),
                NavigationDestination(icon: Icon(Icons.push_pin), label: 'Papan'),
                NavigationDestination(icon: Icon(Icons.forum), label: 'Tim'),
                NavigationDestination(icon: Icon(Icons.gavel), label: 'Kesimpulan'),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BuktiTab extends StatelessWidget {
  const _BuktiTab();

  @override
  Widget build(BuildContext context) {
    final c = game.current;
    final f = game.found.length;
    return ListView(padding: _pad, children: [
      Row(children: [
        Expanded(child: Text('Terkumpul $f dari ${c.clues.length} bukti', style: AppText.small)),
        DifficultyBadge(c.level),
      ]),
      const Gap(AppSpace.sm),
      ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: LinearProgressIndicator(value: f / c.clues.length, minHeight: AppSpace.sm),
      ),
      const Gap(AppSpace.lg),
      for (final k in c.clues)
        if (game.found.contains(k.id))
          CaseCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClueTitle(k),
              Text(k.kind, style: AppText.caption),
              if (k.kind == 'Foto')
                Container(
                  height: 120,
                  margin: const EdgeInsets.symmetric(vertical: AppSpace.md),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.panel,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(Icons.photo_camera_outlined, size: 56, color: AppColors.muted),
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
    final n = game.picks.length;
    return Column(children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.md, AppSpace.lg, AppSpace.sm),
        child: Text('Geser kartu sesuka hati. Ketuk dua kartu, lalu hubungkan dengan tali merah.',
            style: AppText.small),
      ),
      const Expanded(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: AppSpace.lg), child: EvidenceBoard()),
      ),
      Padding(
        padding: _pad,
        child: Row(children: [
          Expanded(
            child: PrimaryButton(
              label: 'Hubungkan ($n/2)',
              icon: Icons.link_rounded,
              onPressed: n == 2 ? () => _link(context) : null,
            ),
          ),
          const Gap(AppSpace.sm),
          OutlinedButton.icon(
            onPressed: () => _insights(context),
            icon: const Icon(Icons.list_alt_rounded),
            label: Text('Temuan (${game.insights.length})'),
          ),
        ]),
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

  Widget _choice(String label, bool on, VoidCallback tap) => ListTile(
        contentPadding: EdgeInsets.zero,
        selected: on,
        leading: Icon(on ? Icons.radio_button_checked : Icons.radio_button_off),
        title: Text(label, style: AppText.body),
        onTap: tap,
      );

  Future<void> _submit() async {
    if (game.suspect == null || game.motif == null || game.evidence.isEmpty) {
      setState(() => _err = 'Pilih pelaku, motif, dan minimal satu bukti.');
      return;
    }
    final ok = await confirm(context,
        title: 'Kirim kesimpulan?',
        body: 'Jawaban tidak dapat diubah setelah dikirim.',
        okLabel: 'Kirim');
    if (!ok || !mounted) return;
    setState(() => _err = null);
    game.submit();
    Navigator.pushNamed(context, AppRouter.result);
  }

  @override
  Widget build(BuildContext context) {
    final c = game.current;
    return ListView(padding: _pad, children: [
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Siapa pelakunya?', style: AppText.title),
          for (final e in c.suspects.entries)
            _choice(e.value, game.suspect == e.key, () => game.choose(s: e.key)),
        ]),
      ),
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Apa motifnya?', style: AppText.title),
          for (final e in c.motifs.entries)
            _choice(e.value, game.motif == e.key, () => game.choose(m: e.key)),
        ]),
      ),
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Bukti pendukung', style: AppText.title),
          const Text('Pilih bukti yang menguatkan kesimpulanmu.', style: AppText.small),
          for (final id in game.found)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(c.clue(id).title, style: AppText.body),
              value: game.evidence.contains(id),
              onChanged: (_) => game.toggleEvidence(id),
            ),
        ]),
      ),
      PrimaryButton(label: 'Kirim kesimpulan', icon: Icons.gavel_rounded, onPressed: _submit),
      if (_err != null)
        Padding(padding: const EdgeInsets.only(top: AppSpace.sm), child: Text(_err!, style: AppText.error)),
    ]);
  }
}
