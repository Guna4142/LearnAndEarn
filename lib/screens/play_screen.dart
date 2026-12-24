import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../content.dart';
import '../logic.dart';
import '../storage.dart';
import '../theme.dart';
import '../voice.dart';
import 'games.dart';

enum _Stage { loading, question, correct, game, exercise, done }

/// One round: question, well done, game, and sometimes an exercise.
class PlayScreen extends StatefulWidget {
  const PlayScreen({super.key});

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  final _random = Random();
  Progress _progress = Progress();
  _Stage _stage = _Stage.loading;
  List<int> _choices = [];
  bool _missed = false;
  ExerciseKind _exercise = ExerciseKind.jump;
  bool _canFinishExercise = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Store.load().then((p) {
      if (!mounted) return;
      _progress = p;
      _nextQuestion();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    Voice.stop();
    super.dispose();
  }

  Letter get _letter => letters[_progress.letter];

  String get _question =>
      'Letter ${_letter.letter}. What starts with ${_letter.letter}?';

  void _nextQuestion() {
    _progress.rollDay(dayKey(DateTime.now()));
    if (_progress.finished) {
      setState(() => _stage = _Stage.done);
      Voice.say('All done for today. Now go and play.');
      return;
    }
    setState(() {
      _stage = _Stage.question;
      _missed = false;
      _choices = choicesFor(_progress.letter, _random);
    });
    Voice.say(_question);
  }

  void _answer(int choice) {
    if (_stage != _Stage.question) return;
    if (choice != _progress.letter) {
      _progress.wrongAnswer();
      Store.save(_progress);
      setState(() => _missed = true);
      Voice.say('Try again! $_question');
      return;
    }
    _progress.rightAnswer(onFirstTry: !_missed);
    Store.save(_progress);
    setState(() => _stage = _Stage.correct);
    Voice.say('Well done! ${_letter.letter} is for ${_letter.word}.');
  }

  void _gameDone() {
    if (_stage != _Stage.game) return;
    _progress.rollDay(dayKey(DateTime.now()));
    final exercise = _progress.gameDone();
    Store.save(_progress);
    if (exercise == null) {
      _nextQuestion();
      return;
    }
    setState(() {
      _stage = _Stage.exercise;
      _exercise = exercise;
      _canFinishExercise = false;
    });
    Voice.say(
      exercise == ExerciseKind.jump ? 'Jump 5 times!' : 'Clap 10 times!',
    );
    // Give the child time to do it before the button works.
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 8), () {
      if (mounted) setState(() => _canFinishExercise = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case _Stage.loading:
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      case _Stage.question:
        return _buildQuestion();
      case _Stage.correct:
        return KidPage(
          color: mint,
          back: true,
          children: [
            const Text(
              '⭐',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 150),
            ),
            const Heading('Well done!', size: 46),
            Heading('${_letter.letter} is for ${_letter.word}', size: 28),
            const SizedBox(height: 40),
            BigButton(
              '▶  Play game',
              color: green,
              onPressed: () => setState(() => _stage = _Stage.game),
            ),
          ],
        );
      case _Stage.game:
        return _progress.nextGame == GameKind.balloons
            ? BalloonGame(
                key: ValueKey(_progress.gamesToday),
                onDone: _gameDone,
              )
            : FeedGame(key: ValueKey(_progress.gamesToday), onDone: _gameDone);
      case _Stage.exercise:
        final jump = _exercise == ExerciseKind.jump;
        return KidPage(
          color: peach,
          back: true,
          children: [
            Text(
              jump ? '🤸' : '👏',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 160),
            ),
            Heading(jump ? 'Jump 5 times!' : 'Clap 10 times!', size: 44),
            const SizedBox(height: 40),
            BigButton(
              _canFinishExercise ? 'I did it!' : 'Keep going…',
              onPressed: _canFinishExercise ? _nextQuestion : null,
            ),
          ],
        );
      case _Stage.done:
        return KidPage(
          color: cream,
          back: true,
          children: [
            const Text(
              '🌙',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 150),
            ),
            const Heading('All done for today!', size: 42),
            const Heading('Now go and play.', size: 26),
            const SizedBox(height: 40),
            BigButton(
              'Home',
              color: blue,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
    }
  }

  Widget _buildQuestion() {
    return KidPage(
      back: true,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: Heading('${_letter.letter} is for…?', size: 42)),
            const SizedBox(width: 16),
            IconButton.filled(
              iconSize: 40,
              tooltip: 'Hear the question',
              onPressed: () => Voice.say(_question),
              icon: const Icon(Icons.volume_up),
            ),
          ],
        ),
        const SizedBox(height: 20),
        for (final i in _choices)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              child: InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () => _answer(i),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LetterPicture(letters[i], size: 88),
                      const SizedBox(width: 24),
                      Flexible(child: Heading(letters[i].word, size: 32)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        if (_missed) const Heading('Try again!', size: 28),
      ],
    );
  }
}

/// The picture for a letter.
class LetterPicture extends StatelessWidget {
  const LetterPicture(this.letter, {super.key, required this.size});
  final Letter letter;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (letter.picture.isNotEmpty) {
      return ExcludeSemantics(
        child: Text(letter.picture, style: TextStyle(fontSize: size * 0.8)),
      );
    }
    // Xylophone: coloured bars, longest first.
    const colors = [
      Colors.red,
      Colors.orange,
      Colors.green,
      Colors.blue,
      Colors.purple,
    ];
    return SizedBox(
      width: size,
      height: size,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var i = 0; i < colors.length; i++)
            Container(
              width: size / 7,
              height: size - i * size / 10,
              color: colors[i],
            ),
        ],
      ),
    );
  }
}
