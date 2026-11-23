import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/clue_title.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/feedback.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

Clue clueOf(String id) => clues.firstWhere((c) => c.id == id);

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
          final body = switch (_tab) {
            0 => const _BuktiTab(),
            1 => const _SaksiTab(),
            2 => const _TeoriTab(),
            3 => const _TimTab(),
            _ => const _KesimpulanTab(),
          };
          return Scaffold(
            appBar: AppBar(
              title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text(caseTitle),
                Text(game.multiplayer ? 'Ruangan ${game.room} · 4 pemain' : 'Mode solo',
                    style: AppText.caption),
              ]),
            ),
            body: SafeArea(child: body),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.folder_open), label: 'Bukti'),
                NavigationDestination(icon: Icon(Icons.record_voice_over), label: 'Saksi'),
                NavigationDestination(icon: Icon(Icons.hub), label: 'Teori'),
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
    final f = game.found.length;
    return ListView(padding: _pad, children: [
      Text('Terkumpul $f dari ${clues.length} petunjuk', style: AppText.small),
      const Gap(AppSpace.sm),
      ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: LinearProgressIndicator(value: f / clues.length, minHeight: AppSpace.sm),
      ),
      const Gap(AppSpace.lg),
      for (final c in clues)
        if (game.found.contains(c.id))
          CaseCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClueTitle(c),
              Text(c.kind, style: AppText.caption),
              if (c.kind == 'Foto')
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
              Text(c.detail, style: AppText.body),
            ]),
          )
        else if (c.answer != null)
          _CodeCard(c),
      const CaseCard(
        locked: true,
        child: Row(children: [
          Icon(Icons.search_rounded, color: AppColors.muted),
          Gap(AppSpace.md),
          Expanded(
            child: Text('Masih ada petunjuk tersembunyi. Tanyai saksi di tab Saksi.',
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
    if (game.tryCode(_c.text)) {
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
    return ListView(padding: _pad, children: [
      for (var i = 0; i < witnesses.length; i++)
        CaseCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.record_voice_over, color: AppColors.detectiveGold),
              const Gap(AppSpace.sm),
              Expanded(child: Text(witnesses[i].name, style: AppText.title)),
            ]),
            const Gap(AppSpace.md),
            if (game.asked.contains(i)) ...[
              Text(witnesses[i].statement, style: AppText.body),
              const Gap(AppSpace.md),
              Text('Bukti baru: ${clueOf(witnesses[i].unlockClue).title}', style: AppText.label),
            ] else ...[
              const Text('Belum ditanyai.', style: AppText.small),
              const Gap(AppSpace.md),
              PrimaryButton(
                label: 'Tanyai ${witnesses[i].name.split(' ').first}',
                icon: Icons.question_answer_rounded,
                onPressed: () {
                  game.ask(i);
                  showMsg(context, 'Bukti baru: ${clueOf(witnesses[i].unlockClue).title}');
                },
              ),
            ],
          ]),
        ),
    ]);
  }
}

class _TeoriTab extends StatefulWidget {
  const _TeoriTab();

  @override
  State<_TeoriTab> createState() => _TeoriTabState();
}

class _TeoriTabState extends State<_TeoriTab> {
  String? _msg;

  void _link() {
    final err = game.link();
    setState(() => _msg = err);
    if (err == null) showMsg(context, 'Hubungan ditemukan. Lihat di bawah.');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(padding: _pad, children: [
      const Text('Pilih dua bukti untuk menguji hubungannya.', style: AppText.small),
      const Gap(AppSpace.md),
      Wrap(spacing: AppSpace.sm, runSpacing: AppSpace.xs, children: [
        for (final id in game.found)
          FilterChip(
            avatar: Icon(kindIcon(clueOf(id).kind), size: AppSpace.xl - AppSpace.xs),
            label: Text(clueOf(id).title),
            selected: game.picks.contains(id),
            onSelected: (_) {
              setState(() => _msg = null);
              game.togglePick(id);
            },
          ),
      ]),
      const Gap(AppSpace.lg),
      PrimaryButton(
        label: 'Hubungkan',
        icon: Icons.link_rounded,
        onPressed: game.picks.length == 2 ? _link : null,
      ),
      if (_msg != null)
        Padding(padding: const EdgeInsets.only(top: AppSpace.sm), child: Text(_msg!, style: AppText.error)),
      const Gap(AppSpace.lg),
      if (game.insights.isEmpty)
        const CaseCard(
          locked: true,
          child: Text('Belum ada hubungan. Mulai dengan menghubungkan dua bukti.', style: AppText.small),
        ),
      for (final t in game.insights)
        CaseCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [
              Icon(Icons.link_rounded, color: AppColors.detectiveGold, size: AppSpace.xl - AppSpace.xs),
              Gap(AppSpace.sm),
              Text('Hubungan ditemukan', style: AppText.label),
            ]),
            const Gap(AppSpace.xs),
            Text(t, style: AppText.body),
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
    return ListView(padding: _pad, children: [
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Siapa pelakunya?', style: AppText.title),
          for (final e in suspects.entries)
            _choice(e.value, game.suspect == e.key, () => game.choose(s: e.key)),
        ]),
      ),
      CaseCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Apa motifnya?', style: AppText.title),
          for (final e in motifs.entries)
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
              title: Text(clueOf(id).title, style: AppText.body),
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
