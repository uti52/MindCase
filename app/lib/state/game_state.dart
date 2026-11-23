import 'dart:async';
import 'dart:math';
import 'package:app/data/case_data.dart';
import 'package:flutter/foundation.dart';

class ChatMsg {
  ChatMsg(this.name, this.text);
  final String name, text;
}

class Result {
  Result(this.suspectPts, this.motifPts, this.evidencePts, this.hit, this.bad);
  final int suspectPts, motifPts, evidencePts, hit, bad;
  int get total => suspectPts + motifPts + evidencePts;
}

/// Instance global yang dipakai semua layar.
final game = GameState();

/// State permainan. Untuk multiplayer sungguhan, ganti createRoom, joinRoom,
/// _bot, dan send dengan Firebase Firestore atau WebSocket.
class GameState extends ChangeNotifier {
  String name = 'Detektif';
  String room = '';
  bool get multiplayer => room.isNotEmpty;

  final Set<String> found = {};
  final Set<int> asked = {};
  final List<String> picks = [];
  final List<String> insights = [];
  final List<ChatMsg> chat = [];
  final Set<String> evidence = {};
  String? suspect, motif;
  Result? result;
  final List<Timer> _timers = [];

  void createRoom() => room = 'MC-${1000 + Random().nextInt(9000)}';

  bool joinRoom(String code) {
    final v = code.trim().toUpperCase();
    if (!RegExp(r'^MC-\d{4}$').hasMatch(v)) return false;
    room = v;
    return true;
  }

  void start() {
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
    found
      ..clear()
      ..addAll(initialClues);
    asked.clear();
    picks.clear();
    insights.clear();
    chat.clear();
    evidence.clear();
    suspect = motif = null;
    result = null;
    if (multiplayer) {
      for (var i = 0; i < bots.length; i++) {
        _timers.add(Timer(Duration(milliseconds: 2500 + i * 7000),
            () => _bot(bots[i][0], bots[i][1])));
      }
    }
    notifyListeners();
  }

  void _bot(String n, String t) {
    chat.add(ChatMsg(n, t));
    notifyListeners();
  }

  bool tryCode(String v) {
    final c = clues.firstWhere((x) => x.answer != null);
    if (v.trim().toUpperCase() != c.answer) return false;
    found.add(c.id);
    if (multiplayer) _bot('Bayu', 'Kode terbuka! Ini motif yang kita cari.');
    notifyListeners();
    return true;
  }

  void ask(int i) {
    asked.add(i);
    found.add(witnesses[i].unlockClue);
    notifyListeners();
  }

  void togglePick(String id) {
    if (!picks.remove(id)) {
      if (picks.length == 2) picks.removeAt(0);
      picks.add(id);
    }
    notifyListeners();
  }

  /// Mengembalikan pesan gagal, atau null bila hubungan valid.
  String? link() {
    if (picks.length != 2) return null;
    final a = picks[0], b = picks[1];
    final r = links['$a-$b'] ?? links['$b-$a'];
    picks.clear();
    String? err;
    if (r == null) {
      err = 'Dua bukti ini belum menunjukkan hubungan yang jelas.';
    } else if (!insights.contains(r)) {
      insights.add(r);
      if (multiplayer) _bot('Citra', 'Hubungan baru: $r');
    }
    notifyListeners();
    return err;
  }

  void send(String text) {
    chat.add(ChatMsg(name, text));
    final b = bots[Random().nextInt(bots.length)][0];
    _timers.add(Timer(const Duration(milliseconds: 1500),
        () => _bot(b, 'Setuju, kita catat di papan teori.')));
    notifyListeners();
  }

  void toggleEvidence(String id) {
    if (!evidence.remove(id)) evidence.add(id);
    notifyListeners();
  }

  void choose({String? s, String? m}) {
    if (s != null) suspect = s;
    if (m != null) motif = m;
    notifyListeners();
  }

  bool submit() {
    if (suspect == null || motif == null || evidence.isEmpty) return false;
    final ps = suspect == correctSuspect ? 40 : 0;
    final pm = motif == correctMotif ? 30 : 0;
    final hit = evidence.where(keyEvidence.contains).length;
    final bad = evidence.length - hit;
    final pe = max(0, (30 * hit / keyEvidence.length).round() - bad * 5);
    result = Result(ps, pm, pe, hit, bad);
    notifyListeners();
    return true;
  }
}