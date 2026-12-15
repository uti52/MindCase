import 'dart:async';
import 'dart:math';
import 'dart:ui' show Offset;

import 'package:app/data/case_data.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../services/auth_service.dart';
import '../services/game_result_service.dart';

class ChatMsg {
  ChatMsg(this.name, this.text);

  final String name;
  final String text;
}

class Result {
  Result(this.suspectPts, this.motifPts, this.evidencePts, this.hit, this.bad);

  final int suspectPts;
  final int motifPts;
  final int evidencePts;
  final int hit;
  final int bad;

  int get total => suspectPts + motifPts + evidencePts;
}

/// Instance global yang digunakan oleh seluruh layar.
final game = GameState();

class GameState extends ChangeNotifier {
  GameState() : _sessionToken = auth.token {
    auth.addListener(_onAuthChanged);
  }

  String? _sessionToken;
  int _loadGeneration = 0;
  String? attemptId;
  Map<String, dynamic>? pendingResult;
  bool resultSaved = false;
  bool savingResult = false;
  bool loadingProgress = false;
  String? resultSaveError;
  String? progressError;
  int completedCases = 0;
  int totalAttempts = 0;
  List<Map<String, dynamic>> investigationHistory = [];

  void _onAuthChanged() {
    name = auth.displayName;
    if (_sessionToken == auth.token) return;
    _sessionToken = auth.token;
    _loadGeneration++;
    best.clear();
    solvedIds.clear();
    investigationHistory = [];
    completedCases = 0;
    totalAttempts = 0;
    loadingProgress = false;
    progressError = null;
    room = '';
    start();
  }

  Future<void> loadUserProgress() async {
    if (!auth.loggedIn) return;
    final token = auth.token;
    final generation = ++_loadGeneration;
    loadingProgress = true;
    progressError = null;
    notifyListeners();
    try {
      final stats = await GameResultService.getStatistics();
      final history = await GameResultService.getHistory();
      if (token != auth.token || generation != _loadGeneration) return;
      final scores = Map<String, dynamic>.from(stats['best_scores'] as Map);
      best
        ..clear()
        ..addAll(scores.map((k, v) => MapEntry(k, (v as num).toInt())));
      solvedIds
        ..clear()
        ..addAll(List<String>.from(stats['solved_ids'] as List));
      completedCases = (stats['completed_cases'] as num).toInt();
      totalAttempts = (stats['total_attempts'] as num).toInt();
      investigationHistory = history;
    } catch (e, stackTrace) {
      debugPrint('ERROR RIWAYAT: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (token == auth.token && generation == _loadGeneration) {
        progressError = 'Riwayat gagal dimuat: $e';
      }
    } finally {
      if (token == auth.token && generation == _loadGeneration) {
        loadingProgress = false;
        notifyListeners();
      }
    }
  }

  Future<void> saveInvestigation() async {
    if (result == null || resultSaved || savingResult) return;
    attemptId ??= const Uuid().v4();
    pendingResult ??= {
      'attempt_id': attemptId!,
      'case_id': current.id,
      'case_title': current.title,
      'difficulty': current.level.label,
      'score': result!.total,
      'is_correct': result!.suspectPts == 40,
      'suspect': current.suspects[suspect] ?? suspect,
      'motif': current.motifs[motif] ?? motif,
      'evidence': evidence.toList(),
      'game_mode': multiplayer ? 'team' : 'solo',
    };
    await retrySaveInvestigation();
  }

  Future<void> retrySaveInvestigation() async {
    if (savingResult || resultSaved || pendingResult == null) return;
    final token = auth.token;
    final attempt = attemptId;
    final payload = Map<String, dynamic>.from(pendingResult!);
    savingResult = true;
    resultSaveError = null;
    notifyListeners();
    try {
      final saved = await GameResultService.saveResult(payload);
      if (token != auth.token || attempt != attemptId) return;
      resultSaved = true;
      final id = saved['case_id'].toString();
      final score = (saved['score'] as num).toInt();
      if (score > (best[id] ?? -1)) best[id] = score;
      if (saved['is_correct'] == true) solvedIds.add(id);
      investigationHistory.removeWhere((e) => e['id'] == saved['id']);
      investigationHistory.insert(0, saved);
      await loadUserProgress();
    } catch (e) {
      if (token == auth.token && attempt == attemptId) {
        resultSaveError = 'Hasil gagal disimpan. Coba lagi.';
      }
    } finally {
      if (token == auth.token && attempt == attemptId) {
        savingResult = false;
        notifyListeners();
      }
    }
  }

  String name = 'Detektif';
  String room = '';

  bool get multiplayer => room.isNotEmpty;

  CaseFile current = allCases.first;

  // Progres antarkasus.
  final Map<String, int> best = {};
  final Set<String> solvedIds = {};

  int get totalScore => best.values.fold(0, (a, b) => a + b);

  // State investigasi.
  final Set<String> found = {};
  final Set<int> asked = {};
  final List<String> picks = [];
  final List<List<String>> pairs = [];
  final List<String> insights = [];
  final List<ChatMsg> chat = [];
  final Set<String> evidence = {};
  final Map<String, Offset> board = {};

  String? suspect;
  String? motif;
  Result? result;

  // Timer pesan bot.
  final List<Timer> _timers = [];

  // Notifier per bagian aplikasi.
  final ChangeNotifier evidenceChanges = ChangeNotifier();
  final ChangeNotifier witnessChanges = ChangeNotifier();
  final ChangeNotifier chatChanges = ChangeNotifier();
  final ChangeNotifier boardChanges = ChangeNotifier();

  // Notifier pilihan kesimpulan.
  final ValueNotifier<String?> suspectSelection = ValueNotifier<String?>(null);

  final ValueNotifier<String?> motifSelection = ValueNotifier<String?>(null);

  // Notifier khusus setiap checkbox bukti.
  final Map<String, ValueNotifier<bool>> _evidenceSelectionById = {};

  // Cache clue agar pencarian berdasarkan ID lebih cepat.
  final Map<String, Clue> _cluesById = {
    for (final clue in allCases.first.clues) clue.id: clue,
  };

  // ============================================================
  // EVIDENCE SELECTION
  // ============================================================

  /// Mengambil notifier khusus untuk satu bukti.
  ///
  /// Gunakan ValueListenableBuilder pada checkbox agar hanya
  /// widget terkait yang dibangun ulang.
  ValueListenable<bool> evidenceSelection(String id) {
    return _evidenceSelectionById.putIfAbsent(
      id,
      () => ValueNotifier<bool>(evidence.contains(id)),
    );
  }

  /// Mengubah pilihan bukti.
  void toggleEvidence(String id) {
    if (!evidence.remove(id)) {
      evidence.add(id);
    }

    final notifier = _evidenceSelectionById[id];

    if (notifier != null) {
      notifier.value = evidence.contains(id);
    }
  }

  // ============================================================
  // CASE MANAGEMENT
  // ============================================================

  void selectCase(CaseFile c) {
    current = c;

    _cluesById
      ..clear()
      ..addEntries(c.clues.map((clue) => MapEntry(clue.id, clue)));

    _notifyGameSections();
    notifyListeners();
  }

  /// Memperbarui seluruh bagian permainan ketika kasus direset
  /// atau diganti.
  void _notifyGameSections() {
    evidenceChanges.notifyListeners();
    witnessChanges.notifyListeners();
    chatChanges.notifyListeners();
    boardChanges.notifyListeners();

    suspectSelection.value = suspect;
    motifSelection.value = motif;

    for (final entry in _evidenceSelectionById.entries) {
      entry.value.value = evidence.contains(entry.key);
    }
  }

  // ============================================================
  // MULTIPLAYER
  // ============================================================

  /// Kode ruangan menyandikan indeks kasus.
  void createRoom() {
    final n = allCases.length;
    final base = 1000 + Random().nextInt(8000);

    var code = base - (base % n) + allCases.indexOf(current);

    if (code < 1000) {
      code += n;
    }

    room = 'MC-$code';
  }

  bool joinRoom(String input) {
    final value = input.trim().toUpperCase();

    final match = RegExp(r'^MC-(\d{4})$').firstMatch(value);

    if (match == null) {
      return false;
    }

    final index = int.parse(match.group(1)!) % allCases.length;

    selectCase(allCases[index]);

    room = value;

    return true;
  }

  // ============================================================
  // GAME START / RESET
  // ============================================================

  void start() {
    attemptId = const Uuid().v4();
    pendingResult = null;
    resultSaved = false;
    savingResult = false;
    resultSaveError = null;
    // Batalkan timer dari permainan sebelumnya.
    for (final timer in _timers) {
      timer.cancel();
    }

    _timers.clear();

    // Reset state investigasi.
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

    suspect = null;
    motif = null;
    result = null;

    // Sinkronkan notifier pilihan.
    suspectSelection.value = null;
    motifSelection.value = null;

    for (final notifier in _evidenceSelectionById.values) {
      notifier.value = false;
    }

    // Perbarui bagian aplikasi yang terkait.
    _notifyGameSections();

    // Jadwalkan pesan bot jika mode multiplayer aktif.
    if (multiplayer) {
      for (var i = 0; i < bots.length; i++) {
        _scheduleBot(
          Duration(milliseconds: 2500 + i * 7000),
          bots[i][0],
          bots[i][1],
        );
      }
    }

    notifyListeners();
  }

  // ============================================================
  // BOT / CHAT
  // ============================================================

  void _scheduleBot(Duration delay, String botName, String text) {
    late final Timer timer;

    timer = Timer(delay, () {
      _timers.remove(timer);
      _bot(botName, text);
    });

    _timers.add(timer);
  }

  void _bot(String botName, String text) {
    chat.add(ChatMsg(botName, text));
    chatChanges.notifyListeners();
  }

  void send(String text) {
    final message = text.trim();

    if (message.isEmpty || bots.isEmpty) {
      return;
    }

    chat.add(ChatMsg(name, message));
    chatChanges.notifyListeners();

    final bot = bots[Random().nextInt(bots.length)][0];

    _scheduleBot(
      const Duration(milliseconds: 1500),
      bot,
      'Setuju, kita catat di papan bukti.',
    );
  }

  // ============================================================
  // EVIDENCE BOARD
  // ============================================================

  /// Posisi kartu menggunakan koordinat relatif 0..1.
  Offset boardPos(String id) {
    return board.putIfAbsent(id, () {
      final index = current.clues
          .indexWhere((clue) => clue.id == id)
          .clamp(0, 8);

      return Offset((index % 3) / 2, ((index ~/ 3).clamp(0, 2)) / 2);
    });
  }

  void moveCard(String id, double dx, double dy) {
    final position = boardPos(id);

    board[id] = Offset(
      (position.dx + dx).clamp(0.0, 1.0).toDouble(),
      (position.dy + dy).clamp(0.0, 1.0).toDouble(),
    );

    boardChanges.notifyListeners();
  }

  void togglePick(String id) {
    if (!picks.remove(id)) {
      if (picks.length == 2) {
        picks.removeAt(0);
      }

      picks.add(id);
    }

    boardChanges.notifyListeners();
  }

  /// Menghubungkan dua bukti.
  /// Mengembalikan pesan error jika hubungan tidak valid.
  String? link() {
    if (picks.length != 2) {
      return null;
    }

    final a = picks[0];
    final b = picks[1];

    final relation = current.links['$a-$b'] ?? current.links['$b-$a'];

    picks.clear();

    String? error;

    if (relation == null) {
      error = 'Dua bukti ini belum menunjukkan hubungan yang jelas.';
    } else if (!insights.contains(relation)) {
      insights.add(relation);
      pairs.add([a, b]);

      if (multiplayer) {
        _bot('Citra', 'Hubungan baru: $relation');
      }
    }

    boardChanges.notifyListeners();

    return error;
  }

  // ============================================================
  // CLUES / WITNESSES
  // ============================================================

  bool tryCode(String clueId, String text) {
    final clue = _cluesById[clueId] ?? current.clue(clueId);

    if (clue.answer == null || text.trim().toUpperCase() != clue.answer) {
      return false;
    }

    found.add(clue.id);

    evidenceChanges.notifyListeners();

    if (multiplayer) {
      _bot('Bayu', 'Kode terbuka! Ada bukti baru di papan.');
    }

    return true;
  }

  void ask(int index) {
    if (asked.contains(index)) {
      return;
    }

    if (index < 0 || index >= current.witnesses.length) {
      return;
    }

    asked.add(index);

    found.add(current.witnesses[index].unlockClue);

    witnessChanges.notifyListeners();
    evidenceChanges.notifyListeners();
  }

  // ============================================================
  // CONCLUSION SELECTION
  // ============================================================

  void choose({String? s, String? m}) {
    if (s != null && suspect != s) {
      suspect = s;
      suspectSelection.value = s;
    }

    if (m != null && motif != m) {
      motif = m;
      motifSelection.value = m;
    }
  }

  // ============================================================
  // SUBMIT / SCORING
  // ============================================================

  bool submit() {
    if (suspect == null ||
        motif == null ||
        evidence.isEmpty ||
        result != null) {
      return false;
    }

    final key = current.keyEvidence;

    final suspectPoints = suspect == current.culprit ? 40 : 0;

    final motifPoints = motif == current.motif ? 30 : 0;

    final hit = evidence.where(key.contains).length;

    final bad = evidence.length - hit;

    final evidencePoints = max(0, (30 * hit / key.length).round() - bad * 5);

    result = Result(suspectPoints, motifPoints, evidencePoints, hit, bad);

    // Notifikasi global hanya untuk ringkasan dan progres.
    notifyListeners();

    return true;
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    auth.removeListener(_onAuthChanged);
    _loadGeneration++;
    for (final timer in _timers) {
      timer.cancel();
    }

    _timers.clear();

    evidenceChanges.dispose();
    witnessChanges.dispose();
    chatChanges.dispose();
    boardChanges.dispose();

    suspectSelection.dispose();
    motifSelection.dispose();

    for (final notifier in _evidenceSelectionById.values) {
      notifier.dispose();
    }

    _evidenceSelectionById.clear();

    super.dispose();
  }
}
