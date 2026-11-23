import 'dart:math';
import 'package:flutter/foundation.dart';

final auth = AuthService();

/// Autentikasi lokal (disimpan di memori) agar alur register -> verifikasi ->
/// login -> game bisa dijalankan tanpa server. Ganti isi fungsi-fungsi ini
/// dengan Firebase Auth atau API Anda; layar tidak perlu diubah.
class AuthService extends ChangeNotifier {
  final Map<String, String> _users = {};
  String? current, pendingEmail, rememberedEmail;
  String? _pendingPass;
  String _code = '';

  /// Kode verifikasi demo. Dengan backend email, hapus getter ini.
  String get demoCode => _code;
  bool get loggedIn => current != null;

  String get displayName {
    final n = (current ?? '').split('@').first;
    return n.isEmpty ? 'Detektif' : n[0].toUpperCase() + n.substring(1);
  }

  static bool validEmail(String v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());

  String _newCode() => (100000 + Random().nextInt(900000)).toString();

  /// Mengembalikan peta galat per field. Kosong berarti berhasil.
  Map<String, String> startRegister(String email, String pass, String confirm) {
    final e = email.trim().toLowerCase();
    final err = <String, String>{};
    if (!validEmail(e)) {
      err['email'] = 'Masukkan email yang valid, contoh nama@email.com.';
    } else if (_users.containsKey(e)) {
      err['email'] = 'Email ini sudah terdaftar. Silakan masuk.';
    }
    if (pass.length < 8) err['password'] = 'Kata sandi minimal 8 karakter.';
    if (confirm != pass) err['confirm'] = 'Konfirmasi tidak sama dengan kata sandi.';
    if (err.isEmpty) {
      pendingEmail = e;
      _pendingPass = pass;
      _code = _newCode();
    }
    return err;
  }

  void resendCode() {
    _code = _newCode();
    notifyListeners();
  }

  bool verify(String code) {
    if (pendingEmail == null || code.trim() != _code) return false;
    _users[pendingEmail!] = _pendingPass!;
    current = pendingEmail;
    pendingEmail = _pendingPass = null;
    notifyListeners();
    return true;
  }

  Map<String, String> login(String email, String pass, {bool remember = false}) {
    final e = email.trim().toLowerCase();
    final err = <String, String>{};
    if (!validEmail(e)) {
      err['email'] = 'Masukkan email yang valid, contoh nama@email.com.';
    }
    if (pass.isEmpty) err['password'] = 'Kata sandi wajib diisi.';
    if (err.isEmpty && _users[e] != pass) {
      err['password'] = 'Email atau kata sandi salah. Belum punya akun? Daftar dulu.';
    }
    if (err.isEmpty) {
      current = e;
      rememberedEmail = remember ? e : null;
      notifyListeners();
    }
    return err;
  }

  void logout() {
    current = null;
    notifyListeners();
  }
}
