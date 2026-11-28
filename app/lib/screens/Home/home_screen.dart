import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/difficulty_badge.dart';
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
      setState(() => _roomError = 'Format kode: MC- lalu 4 angka.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListenableBuilder(
              listenable: game,
              builder: (context, _) {
                final shown = allCases.where((c) => _filter == null || c.level == _filter).toList();
                return ListView(padding: const EdgeInsets.all(AppSpace.xl), children: [
                  Row(children: [
                    CircleAvatar(
                      backgroundColor: AppColors.panelRaised,
                      child: Text(auth.displayName.substring(0, 1), style: AppText.label),
                    ),
                    const Gap(AppSpace.md),
                    Expanded(child: Text('Halo, ${auth.displayName}', style: AppText.small)),
                    IconButton(
                      tooltip: 'Keluar dari akun',
                      icon: const Icon(Icons.logout_rounded),
                      onPressed: () {
                        auth.logout();
                        Navigator.pushNamedAndRemoveUntil(context, AppRouter.login2, (_) => false);
                      },
                    ),
                  ]),
                  const Gap(AppSpace.lg),
                  const Text('MindCase', style: AppText.display),
                  const Gap(AppSpace.xs),
                  const Text('Pilih kasus, kumpulkan bukti, pasang tali merahnya.', style: AppText.small),
                  const Gap(AppSpace.xl),
                  Row(children: [
                    Expanded(child: _Stat(Icons.task_alt, '${game.solvedIds.length}/${allCases.length}', 'Kasus terpecahkan')),
                    const Gap(AppSpace.md),
                    Expanded(child: _Stat(Icons.emoji_events_outlined, '${game.totalScore}', 'Total skor')),
                  ]),
                  const Gap(AppSpace.lg),
                  CaseCard(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Gabung ruangan teman', style: AppText.title),
                      const Gap(AppSpace.md),
                      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _room,
                            label: 'Kode ruangan',
                            hint: 'MC-4821',
                            textInputAction: TextInputAction.go,
                            onSubmitted: (_) => _join(),
                            errorText: _roomError,
                          ),
                        ),
                        const Gap(AppSpace.sm),
                        SizedBox(
                          height: 56,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.detectiveGold,
                              side: const BorderSide(color: AppColors.detectiveGold),
                            ),
                            onPressed: _join,
                            child: const Text('Gabung'),
                          ),
                        ),
                      ]),
                    ]),
                  ),
                  const Gap(AppSpace.sm),
                  Semantics(header: true, child: const Text('Pilih kasus', style: AppText.h1)),
                  const Gap(AppSpace.md),
                  Wrap(spacing: AppSpace.sm, runSpacing: AppSpace.sm, children: [
                    ChoiceChip(
                      label: Text('Semua (${allCases.length})'),
                      selected: _filter == null,
                      onSelected: (_) => setState(() => _filter = null),
                    ),
                    for (final d in Difficulty.values)
                      ChoiceChip(
                        label: Text('${d.label} (${allCases.where((c) => c.level == d).length})'),
                        selected: _filter == d,
                        onSelected: (_) => setState(() => _filter = d),
                      ),
                  ]),
                  const Gap(AppSpace.lg),
                  for (final c in shown) _CaseTile(c),
                ]);
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.icon, this.value, this.label);
  final IconData icon;
  final String value, label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSpace.lg),
        decoration: BoxDecoration(
          color: AppColors.panelRaised,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(children: [
          Icon(icon, color: AppColors.detectiveGold),
          const Gap(AppSpace.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(value, style: AppText.title),
              Text(label, style: AppText.caption),
            ]),
          ),
        ]),
      );
}

class _CaseTile extends StatelessWidget {
  const _CaseTile(this.c);
  final CaseFile c;

  @override
  Widget build(BuildContext context) {
    final color = levelColor(c.level);
    final solved = game.solvedIds.contains(c.id);
    final best = game.best[c.id];
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: Material(
        color: AppColors.panelRaised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: const BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => openCaseSheet(context, c),
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.lg),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(c.icon, color: color),
              ),
              const Gap(AppSpace.md),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.title, style: AppText.title),
                  Text(c.place, style: AppText.caption),
                  const Gap(AppSpace.sm),
                  Wrap(spacing: AppSpace.sm, runSpacing: AppSpace.xs, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    DifficultyBadge(c.level),
                    if (solved)
                      const Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.check_circle, size: 16, color: AppColors.successText),
                        Gap(AppSpace.xs),
                        Text('Terpecahkan', style: TextStyle(fontSize: 13, color: AppColors.successText)),
                      ])
                    else if (best != null)
                      Text('Skor terbaik $best', style: AppText.caption),
                  ]),
                ]),
              ),
              const Icon(Icons.chevron_right, color: AppColors.muted),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Lembar ringkasan kasus: ringkasan, statistik, dan pilihan mode main.
void openCaseSheet(BuildContext context, CaseFile c) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.panelRaised,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
    builder: (sheet) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(AppSpace.xl, 0, AppSpace.xl, AppSpace.xl),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(c.icon, color: levelColor(c.level)),
            const Gap(AppSpace.sm),
            DifficultyBadge(c.level),
          ]),
          const Gap(AppSpace.md),
          Text(c.title, style: AppText.h1),
          Text(c.place, style: AppText.small),
          const Gap(AppSpace.md),
          Text(c.intro, style: AppText.body),
          const Gap(AppSpace.md),
          Text('${c.suspects.length} tersangka · ${c.clues.length} bukti · sekitar ${c.minutes} menit',
              style: AppText.caption),
          if (game.best[c.id] != null) ...[
            const Gap(AppSpace.xs),
            Text('Skor terbaikmu: ${game.best[c.id]} dari 100', style: AppText.label),
          ],
          const Gap(AppSpace.xl),
          PrimaryButton(
            label: 'Main solo',
            icon: Icons.search_rounded,
            onPressed: () {
              game.selectCase(c);
              game.room = '';
              game.start();
              Navigator.pop(sheet);
              Navigator.pushNamed(context, AppRouter.play);
            },
          ),
          const Gap(AppSpace.md),
          SecondaryButton(
            label: 'Buat ruangan multiplayer',
            icon: Icons.group_add_rounded,
            onPressed: () {
              game.selectCase(c);
              game.createRoom();
              Navigator.pop(sheet);
              Navigator.pushNamed(context, AppRouter.lobby);
            },
          ),
        ]),
      ),
    ),
  );
}
