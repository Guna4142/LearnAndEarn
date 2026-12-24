// Game rules. No Flutter imports, so these can be tested on their own.
import 'dart:math';

const int exerciseEvery = 2;
const int minLimit = 1;
const int maxLimit = 20;
const int letterCount = 26;

enum GameKind { balloons, feed }

enum ExerciseKind { jump, clap }

class Progress {
  int letter = 0;
  int limit = 5;
  String day = '';
  int gamesToday = 0;
  int answered = 0;
  int firstTry = 0;
  Set<int> practice = {};

  bool get finished => gamesToday >= limit;

  GameKind get nextGame =>
      gamesToday.isEven ? GameKind.balloons : GameKind.feed;

  void rollDay(String today) {
    if (day == today) return;
    day = today;
    gamesToday = 0;
    answered = 0;
    firstTry = 0;
    practice = {};
  }

  void wrongAnswer() => practice.add(letter);

  void rightAnswer({required bool onFirstTry}) {
    answered++;
    if (onFirstTry) firstTry++;
  }

  /// Call when a game ends. Returns the exercise to do now, or null.
  ExerciseKind? gameDone() {
    gamesToday++;
    letter = (letter + 1) % letterCount;
    if (gamesToday % exerciseEvery != 0) return null;
    final turn = gamesToday ~/ exerciseEvery - 1;
    return ExerciseKind.values[turn % ExerciseKind.values.length];
  }

  Map<String, dynamic> toJson() => {
    'letter': letter,
    'limit': limit,
    'day': day,
    'gamesToday': gamesToday,
    'answered': answered,
    'firstTry': firstTry,
    'practice': practice.toList(),
  };

  static Progress fromJson(Map<String, dynamic> j) => Progress()
    ..letter = ((j['letter'] as int?) ?? 0) % letterCount
    ..limit = ((j['limit'] as int?) ?? 5).clamp(minLimit, maxLimit).toInt()
    ..day = (j['day'] as String?) ?? ''
    ..gamesToday = (j['gamesToday'] as int?) ?? 0
    ..answered = (j['answered'] as int?) ?? 0
    ..firstTry = (j['firstTry'] as int?) ?? 0
    ..practice = {...((j['practice'] as List?) ?? []).cast<int>()};
}

/// The right answer plus two others, in random order.
List<int> choicesFor(int letter, Random random) {
  final others = [
    for (var i = 0; i < letterCount; i++)
      if (i != letter) i,
  ]..shuffle(random);
  return [letter, others[0], others[1]]..shuffle(random);
}

String dayKey(DateTime t) => '${t.year}-${t.month}-${t.day}';
