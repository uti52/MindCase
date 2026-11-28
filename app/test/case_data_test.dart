import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('minimal 12 kasus dengan ketiga tingkat', () {
    expect(allCases.length, greaterThanOrEqualTo(12));
    for (final d in Difficulty.values) {
      expect(allCases.where((c) => c.level == d), isNotEmpty, reason: d.label);
    }
    expect(allCases.map((c) => c.id).toSet().length, allCases.length);
  });

  for (final c in allCases) {
    test('integritas kasus ${c.id} ${c.title}', () {
      final ids = c.clues.map((k) => k.id).toSet();
      final locked = c.clues.where((k) => k.answer != null).map((k) => k.id).toSet();
      final unlocked = c.witnesses.map((w) => w.unlockClue).toSet();
      expect(c.suspects.containsKey(c.culprit), isTrue);
      expect(c.motifs.containsKey(c.motif), isTrue);
      expect(ids.containsAll(c.keyEvidence), isTrue);
      expect(ids.containsAll(c.initial), isTrue);
      expect(ids, c.initial.toSet()..addAll(unlocked)..addAll(locked), reason: 'semua bukti harus terjangkau');
      for (final k in c.links.keys) {
        final p = k.split('-');
        expect(ids.containsAll(p), isTrue, reason: k);
      }
      for (final k in c.clues.where((k) => k.answer != null)) {
        final shift = int.parse(RegExp(r'(\d+) langkah').firstMatch(k.hint!)!.group(1)!);
        expect(caesar(k.cipher!, 26 - shift), k.answer);
      }
    });
  }

  test('skor penuh bila pelaku, motif, dan semua bukti kunci benar', () {
    final g = GameState()..selectCase(allCases.first)..start();
    final c = g.current;
    for (var i = 0; i < c.witnesses.length; i++) {
      g.ask(i);
    }
    g.choose(s: c.culprit, m: c.motif);
    for (final k in c.keyEvidence) {
      g.toggleEvidence(k);
    }
    expect(g.submit(), isTrue);
    expect(g.result!.total, 100);
    expect(g.solvedIds, contains(c.id));
  });

  test('pelaku salah tidak mendapat poin pelaku', () {
    final g = GameState()..selectCase(allCases.first)..start();
    final wrong = g.current.suspects.keys.firstWhere((k) => k != g.current.culprit);
    g.choose(s: wrong, m: g.current.motif);
    g.toggleEvidence(g.current.initial.first);
    g.submit();
    expect(g.result!.suspectPts, 0);
    expect(g.solvedIds, isEmpty);
  });

  test('kode ruangan menyandikan kasus yang sama', () {
    for (var i = 0; i < allCases.length; i++) {
      final host = GameState()..selectCase(allCases[i])..createRoom();
      expect(RegExp(r'^MC-\d{4}$').hasMatch(host.room), isTrue, reason: host.room);
      final guest = GameState();
      expect(guest.joinRoom(host.room), isTrue);
      expect(guest.current.id, allCases[i].id);
    }
    expect(GameState().joinRoom('salah'), isFalse);
  });

  test('hubungan valid menambah tali di papan, yang tidak valid tidak', () {
    final g = GameState()..selectCase(allCases.first)..start();
    g.togglePick('c1');
    g.togglePick('c3');
    expect(g.link(), isNotNull);
    expect(g.pairs, isEmpty);
    g.ask(0);
    g.togglePick('c1');
    g.togglePick('c4');
    expect(g.link(), isNull);
    expect(g.pairs.length, 1);
  });
}
