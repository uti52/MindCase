import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_spacing.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_text_styles.dart';
import 'package:app/data/case_data.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/state/game_state.dart';
import 'package:app/widgets/case_card.dart';
import 'package:app/widgets/custom_text_field.dart';
import 'package:app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final _name = TextEditingController(text: game.name);
  final _room = TextEditingController();
  String? _roomError;

  @override
  void dispose() {
    _name.dispose();
    _room.dispose();
    super.dispose();
  }

  void _syncName() =>
      game.name = _name.text.trim().isEmpty ? 'Detektif' : _name.text.trim();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(padding: const EdgeInsets.all(AppSpace.xl), children: [
              Row(children: [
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
              const Gap(AppSpace.sm),
              const Text('MindCase', style: AppText.display),
              const Gap(AppSpace.xs),
              const Text('Pilih kasus dan mulai menyelidiki.', style: AppText.small),
              const Gap(AppSpace.xl),
              CaseCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text(caseTitle, style: AppText.title),
                  const Gap(AppSpace.sm),
                  const Text(caseIntro, style: AppText.body),
                  const Gap(AppSpace.md),
                  Text('${suspects.length} tersangka · ${clues.length} petunjuk · 1–4 pemain',
                      style: AppText.caption),
                ]),
              ),
              CustomTextField(
                controller: _name,
                label: 'Nama detektif',
                textInputAction: TextInputAction.done,
              ),
              const Gap(AppSpace.lg),
              PrimaryButton(
                label: 'Main solo',
                icon: Icons.search_rounded,
                onPressed: () {
                  _syncName();
                  game.room = '';
                  game.start();
                  Navigator.pushNamed(context, AppRouter.play);
                },
              ),
              const Gap(AppSpace.md),
              SecondaryButton(
                label: 'Buat ruangan multiplayer',
                icon: Icons.group_add_rounded,
                onPressed: () {
                  _syncName();
                  game.createRoom();
                  Navigator.pushNamed(context, AppRouter.lobby);
                },
              ),
              const Gap(AppSpace.xl),
              const Text('Atau gabung ruangan teman', style: AppText.label),
              const Gap(AppSpace.sm),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  child: CustomTextField(
                    controller: _room,
                    label: 'Kode ruangan',
                    hint: 'MC-4821',
                    textInputAction: TextInputAction.done,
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
                    onPressed: () {
                      _syncName();
                      if (game.joinRoom(_room.text)) {
                        setState(() => _roomError = null);
                        Navigator.pushNamed(context, AppRouter.lobby);
                      } else {
                        setState(() => _roomError = 'Format kode: MC- lalu 4 angka.');
                      }
                    },
                    child: const Text('Gabung'),
                  ),
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}
