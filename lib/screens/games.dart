import 'package:flutter/material.dart';

import '../theme.dart';
import '../voice.dart';

class BalloonGame extends StatefulWidget {
  const BalloonGame({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<BalloonGame> createState() => _BalloonGameState();
}

class _BalloonGameState extends State<BalloonGame> {
  static const _colors = [
    Colors.red,
    blue,
    Colors.orange,
    Colors.green,
    Colors.purple,
  ];
  final _popped = <int>{};

  @override
  void initState() {
    super.initState();
    Voice.say('Pop the balloons!');
  }

  void _pop(int i) {
    if (_popped.contains(i)) return;
    setState(() => _popped.add(i));
    Voice.say(
      _popped.length == _colors.length ? '5. Great!' : '${_popped.length}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return KidPage(
      back: true,
      children: [
        const Heading('Pop the balloons!'),
        Heading('${_popped.length}', size: 72),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 24,
          runSpacing: 24,
          children: [
            for (var i = 0; i < _colors.length; i++)
              Semantics(
                button: true,
                label: 'Balloon ${i + 1}',
                child: GestureDetector(
                  onTap: () => _pop(i),
                  child: Container(
                    width: 110,
                    height: 140,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _popped.contains(i)
                          ? Colors.transparent
                          : _colors[i],
                      borderRadius: const BorderRadius.all(
                        Radius.elliptical(55, 70),
                      ),
                    ),
                    child: _popped.contains(i)
                        ? const Text('💥', style: TextStyle(fontSize: 56))
                        : null,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 32),
        if (_popped.length == _colors.length)
          BigButton('Great! Next', color: green, onPressed: widget.onDone),
      ],
    );
  }
}

class FeedGame extends StatefulWidget {
  const FeedGame({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<FeedGame> createState() => _FeedGameState();
}

class _FeedGameState extends State<FeedGame> {
  final _eaten = <int>{};

  @override
  void initState() {
    super.initState();
    Voice.say('Feed me 3 apples!');
  }

  void _eat(int i) {
    if (_eaten.contains(i)) return;
    setState(() => _eaten.add(i));
    Voice.say(_eaten.length == 3 ? '3. Yummy!' : '${_eaten.length}');
  }

  @override
  Widget build(BuildContext context) {
    return KidPage(
      color: cream,
      back: true,
      children: [
        const Heading('Feed me 3 apples!'),
        Image.asset('assets/owl.png', height: 200),
        Heading('${_eaten.length} of 3', size: 48),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (var i = 0; i < 3; i++)
              Opacity(
                opacity: _eaten.contains(i) ? 0.2 : 1,
                child: IconButton(
                  tooltip: 'Apple ${i + 1}',
                  onPressed: () => _eat(i),
                  icon: const Text('🍎', style: TextStyle(fontSize: 64)),
                ),
              ),
          ],
        ),
        const SizedBox(height: 32),
        if (_eaten.length == 3)
          BigButton('Yummy! Next', color: green, onPressed: widget.onDone),
      ],
    );
  }
}
