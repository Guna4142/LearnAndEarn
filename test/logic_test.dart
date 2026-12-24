import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:learn_and_play/content.dart';
import 'package:learn_and_play/logic.dart';

void main() {
  test('26 letters in order, each word starts with its letter', () {
    expect(letters.length, letterCount);
    for (var i = 0; i < letterCount; i++) {
      expect(letters[i].letter, String.fromCharCode(65 + i));
      expect(letters[i].word.startsWith(letters[i].letter), isTrue);
    }
  });

  test('choices hold the answer and two different others', () {
    final random = Random(1);
    for (var i = 0; i < letterCount; i++) {
      final c = choicesFor(i, random);
      expect(c.toSet().length, 3);
      expect(c, contains(i));
    }
  });

  test('the day ends at the limit and exercises take turns', () {
    final p = Progress()..rollDay('d1');
    final done = [for (var i = 0; i < 5; i++) p.gameDone()];
    expect(done, [null, ExerciseKind.jump, null, ExerciseKind.clap, null]);
    expect(p.finished, isTrue);
    p.rollDay('d2');
    expect(p.finished, isFalse);
    expect(p.letter, 5);
  });

  test('progress survives saving', () {
    final p = Progress()
      ..rollDay('d1')
      ..wrongAnswer()
      ..gameDone();
    final q = Progress.fromJson(p.toJson());
    expect(q.letter, 1);
    expect(q.gamesToday, 1);
    expect(q.practice, {0});
  });
}
