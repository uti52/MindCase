import 'dart:async';
import 'dart:math';
import 'dart:ui' show Offset;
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

/// State permainan untuk kasus yang sedang dimainkan ([current]) dan progres
/// antarkasus ([best], [solvedIds]). Untuk multiplayer sungguhan, ganti
/// createRoom, joinRoom, _bot, dan send dengan Firebase Firestore atau WebSocket.
class GameState extends ChangeNotifier {
  String name = 'Detektif';
  String room = '';
  bool get multiplayer => room.isNotEmpty;

  CaseFile current = allCases.first;
  final Map<String, int> best = {};
  final Set<String> solvedIds = {};
  int get totalScore => best.values.fold(0, (a, b) => a + b);

  final Set<String> found = {};
  final Set<int> asked = {};
  final List<String> picks = [];
  final List<List<String>> pairs = [];
  final List<String> insights = [];
  final List<ChatMsg> chat = [];
  final Set<String> evidence = {};
  final Map<String, Offset> board = {};
  String? suspect, motif;
  Result? result;
  final List<Timer> _timers = [];

  void selectCase(CaseFile c) {
    current = c;
    notifyListeners();
  }

  /// Kode ruangan menyandikan kasus: nomor % jumlah kasus = indeks kasus.
  void createRoom() {
    final n = allCases.length;
    final base = 1000 + Random().nextInt(8000);
    var code = base - (base % n) + allCases.indexOf(current);
    if (code < 1000) code += n;
    room = 'MC-$code';
  }

  bool joinRoom(String input) {
    final v = input.trim().toUpperCase();
    final m = RegExp(r'^MC-(\d{4})$').firstMatch(v);
    if (m == null) return false;
    current = allCases[int.parse(m.group(1)!) % allCases.length];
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
      ..addAll(current.initial);
    asked.clear();
    picks.clear();
    pairs.clear();
    insights.clear();
    chat.clear();
    evidence.clear();
    board.clear();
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

  /// Posisi kartu di papan bukti sebagai pecahan 0..1 dari area yang bisa dipakai.
  Offset boardPos(String id) => board.putIfAbsent(id, () {
        final i = found.toList().indexOf(id);
        return Offset((i % 3) / 2, ((i ~/ 3).clamp(0, 2)) / 2);
      });

  void moveCard(String id, double dx, double dy) {
    final p = boardPos(id);
    board[id] = Offset((p.dx + dx).clamp(0.0, 1.0).toDouble(), (p.dy + dy).clamp(0.0, 1.0).toDouble());
    notifyListeners();
  }

  bool tryCode(String clueId, String text) {
    final c = current.clue(clueId);
    if (c.answer == null || text.trim().toUpperCase() != c.answer) return false;
    found.add(c.id);
    if (multiplayer) _bot('Bayu', 'Kode terbuka! Ada bukti baru di papan.');
    notifyListeners();
    return true;
  }

  void ask(int i) {
    asked.add(i);
    found.add(current.witnesses[i].unlockClue);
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
    final r = current.links['$a-$b'] ?? current.links['$b-$a'];
    picks.clear();
    String? err;
    if (r == null) {
      err = 'Dua bukti ini belum menunjukkan hubungan yang jelas.';
    } else if (!insights.contains(r)) {
      insights.add(r);
      pairs.add([a, b]);
      if (multiplayer) _bot('Citra', 'Hubungan baru: $r');
    }
    notifyListeners();
    return err;
  }

  void send(String text) {
    chat.add(ChatMsg(name, text));
    final b = bots[Random().nextInt(bots.length)][0];
    _timers.add(Timer(const Duration(milliseconds: 1500),
        () => _bot(b, 'Setuju, kita catat di papan bukti.')));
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
    final key = current.keyEvidence;
    final ps = suspect == current.culprit ? 40 : 0;
    final pm = motif == current.motif ? 30 : 0;
    final hit = evidence.where(key.contains).length;
    final bad = evidence.length - hit;
    final pe = max(0, (30 * hit / key.length).round() - bad * 5);
    result = Result(ps, pm, pe, hit, bad);
    final total = result!.total;
    if (total > (best[current.id] ?? -1)) best[current.id] = total;
    if (ps == 40) solvedIds.add(current.id);
    notifyListeners();
    return true;
  }
}
