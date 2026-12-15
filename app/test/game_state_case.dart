import 'package:app/data/case_data.dart';
import 'package:app/state/game_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GameState', () {
    late GameState state;
    setUp(() {
      state = GameState();
    });

    test('start resets progress and loads initial clues', () {
      state.start();
      expect(state.found, containsAll(state.current.initial));
      expect(state.asked, isEmpty);
      expect(state.result, isNull);
    });

    test('asking a witness unlocks clue once', () {
      state.start();
      state.ask(0);
      final count = state.found.length;
      state.ask(0);
      expect(state.asked, contains(0));
      expect(state.found.length, count);
    });

    test('valid clue relationship creates one insight', () {
      state.start();
      state.togglePick('c1');
      state.togglePick('c4');
      expect(state.link(), isNull);
      expect(state.insights, hasLength(1));
      expect(state.link(), isNull);
      expect(state.insights, hasLength(1));
    });

    test('valid accusation produces a result', () {
      state.start();
      state.choose(s: state.current.culprit, m: state.current.motif);
      for (final id in state.current.keyEvidence) {
        if (state.found.contains(id)) state.toggleEvidence(id);
      }
      // All key clues are selected directly to exercise the scoring contract.
      state.evidence.addAll(state.current.keyEvidence);
      expect(state.submit(), isTrue);
      expect(state.result?.total, 100);
      expect(state.solvedIds, contains(state.current.id));
    });

    test('case lookup remains valid after selecting another case', () {
      state.selectCase(allCases.last);
      state.start();
      expect(state.current.clue(state.current.clues.first.id), isA<Clue>());
    });
  });
}
