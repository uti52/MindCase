import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;

import '../../core/config/api_config.dart';
import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/auth_service.dart';
import '../../state/game_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? user;
  bool loading = true;
  bool loggingOut = false;
  String? error;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    setState(() {
      loading = true;
      error = null;
    });

    try {
      final response = await http
          .get(
            Uri.parse(ApiConfig.profile),
            headers: auth.headers(authenticated: true),
          )
          .timeout(const Duration(seconds: 15));

      if (!mounted) return;

      if (response.statusCode == 401) {
        await auth.clearSession();

        if (!mounted) return;

        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouter.login3,
          (_) => false,
        );

        return;
      }

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil informasi profil.');
      }

      final data = jsonDecode(response.body);

      setState(() {
        user = Map<String, dynamic>.from(data['user']);
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        error =
            'Profil tidak dapat dimuat. '
            'Periksa koneksi server.';
      });
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> logout() async {
    if (loggingOut) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.white,
        title: Text('Keluar dari akun?', style: AppText.courier(size: 22)),
        content: Text(
          'Kamu harus masuk kembali untuk '
          'melanjutkan investigasi.',
          style: AppText.inter(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => loggingOut = true);

    try {
      await auth.logout();
    } catch (_) {
      await auth.clearSession();
    }

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, AppRouter.login3, (_) => false);
  }

  Widget info(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.navy),
      title: Text(
        label,
        style: AppText.inter(size: 12, color: AppColors.textSecondary),
      ),
      subtitle: Text(value, style: AppText.inter(weight: FontWeight.w600)),
    );
  }

  Widget stat(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: AppText.courier(size: 26)),
          const SizedBox(height: 5),
          Text(label, style: AppText.inter(size: 11)),
        ],
      ),
    );
  }

  String joinDate() {
    final date = DateTime.tryParse(user?['created_at']?.toString() ?? '');

    if (date == null) return '-';

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final name = user?['name']?.toString() ?? auth.displayName;

    final email = user?['email']?.toString() ?? auth.current ?? '-';

    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        title: Text(
          'Detective Profile',
          style: AppText.courier(size: 22, color: AppColors.white),
        ),
      ),

      body: loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.orange),
            )
          : error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      error!,
                      textAlign: TextAlign.center,
                      style: AppText.inter(),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: loadProfile,
                      child: const Text('Coba Lagi'),
                    ),
                    TextButton(onPressed: logout, child: const Text('Keluar')),
                  ],
                ),
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: AppColors.navy,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 44,
                            backgroundColor: AppColors.white,
                            child: Text(
                              name.isEmpty ? '?' : name[0].toUpperCase(),
                              style: AppText.courier(size: 38),
                            ),
                          ).animate().scale(
                            begin: const Offset(.8, .8),
                            end: const Offset(1, 1),
                            duration: 450.ms,
                          ),

                          const SizedBox(height: 16),

                          Text(
                            'INVESTIGATOR FILE',
                            style: AppText.courier(
                              size: 11,
                              color: AppColors.orange,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            name,
                            textAlign: TextAlign.center,
                            style: AppText.courier(
                              size: 28,
                              color: AppColors.white,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            email,
                            style: AppText.inter(color: AppColors.white),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 350.ms),

                    const SizedBox(height: 24),

                    Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.divider),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Personal Information',
                                style: AppText.courier(size: 22),
                              ),
                              const Divider(),
                              info(Icons.person_outline, 'Nama detektif', name),
                              const Divider(),
                              info(Icons.mail_outline, 'Alamat email', email),
                              const Divider(),
                              info(
                                Icons.badge_outlined,
                                'Investigator ID',
                                'MC-${user?['id'] ?? '-'}',
                              ),
                              const Divider(),
                              info(
                                Icons.calendar_today,
                                'Bergabung sejak',
                                joinDate(),
                              ),
                            ],
                          ),
                        )
                        .animate(delay: 150.ms)
                        .fadeIn()
                        .slideY(begin: .05, end: 0),

                    const SizedBox(height: 24),

                    Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.divider),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Investigation Record',
                                style: AppText.courier(size: 22),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  stat('Selesai', '${game.solvedIds.length}'),
                                  stat('Total Skor', '${game.totalScore}'),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Statistik sesi permainan lokal.',
                                style: AppText.inter(
                                  size: 11,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        )
                        .animate(delay: 250.ms)
                        .fadeIn()
                        .slideY(begin: .05, end: 0),

                    const SizedBox(height: 28),

                    OutlinedButton.icon(
                      onPressed: loggingOut ? null : logout,
                      icon: const Icon(Icons.logout, color: AppColors.orange),
                      label: Text(
                        loggingOut ? 'Memproses...' : 'Keluar dari akun',
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
