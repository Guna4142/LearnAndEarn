import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../content.dart';
import '../logic.dart';
import '../storage.dart';
import '../theme.dart';

/// First visit: choose a PIN (typed twice). Later: enter it.
class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _input = TextEditingController();
  String? _saved;
  String? _first;
  String? _error;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    Store.pin().then((pin) {
      if (mounted) {
        setState(() {
          _saved = pin;
          _loaded = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final pin = _input.text;
    if (!_loaded || pin.length != 4) return;
    _input.clear();
    if (_saved != null) {
      if (pin == _saved) {
        _openArea();
      } else {
        setState(() => _error = 'Wrong PIN');
      }
      return;
    }
    if (_first == null) {
      setState(() {
        _first = pin;
        _error = null;
      });
      return;
    }
    if (pin != _first) {
      setState(() {
        _first = null;
        _error = 'The two PINs did not match. Start again.';
      });
      return;
    }
    await Store.setPin(pin);
    if (mounted) _openArea();
  }

  void _openArea() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ParentScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = _saved != null
        ? 'Enter your PIN'
        : _first == null
        ? 'Choose a 4-digit PIN'
        : 'Type the PIN again';
    return KidPage(
      back: true,
      children: [
        const Heading('Parents only'),
        const SizedBox(height: 16),
        Heading(title, size: 20),
        TextField(
          controller: _input,
          autofocus: true,
          obscureText: true,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 4,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(fontSize: 40, letterSpacing: 16),
          decoration: InputDecoration(errorText: _error),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: 16),
        BigButton('OK', color: blue, onPressed: _submit),
      ],
    );
  }
}

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  Progress? _progress;

  @override
  void initState() {
    super.initState();
    Store.load().then((p) {
      if (mounted) setState(() => _progress = p);
    });
  }

  void _change(void Function(Progress) update) {
    final progress = _progress!;
    setState(() => update(progress));
    Store.save(progress);
  }

  @override
  Widget build(BuildContext context) {
    final p = _progress;
    if (p == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final practice = [for (final i in p.practice) letters[i].letter]..sort();
    return KidPage(
      back: true,
      children: [
        const Heading('Parent area'),
        const SizedBox(height: 24),
        const Heading('Games per day', size: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              tooltip: 'Fewer games',
              onPressed: p.limit > minLimit
                  ? () => _change((p) => p.limit--)
                  : null,
              icon: const Icon(Icons.remove),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Heading('${p.limit}'),
            ),
            IconButton.filledTonal(
              tooltip: 'More games',
              onPressed: p.limit < maxLimit
                  ? () => _change((p) => p.limit++)
                  : null,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        const Divider(height: 40),
        const Heading('Today', size: 22),
        Text('Games played: ${p.gamesToday}', textAlign: TextAlign.center),
        Text(
          'Right on first try: ${p.firstTry} of ${p.answered}',
          textAlign: TextAlign.center,
        ),
        Text(
          'Needs practice: ${practice.isEmpty ? 'none' : practice.join(', ')}',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        OutlinedButton(
          onPressed: () => _change((p) => p.letter = 0),
          child: const Text('Start again from A'),
        ),
        Text(
          'Next letter: ${letters[p.letter].letter}',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
