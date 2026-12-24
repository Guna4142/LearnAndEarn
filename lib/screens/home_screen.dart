import 'package:flutter/material.dart';

import '../theme.dart';
import 'craft_screen.dart';
import 'parent_screen.dart';
import 'play_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return KidPage(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _open(context, const PinScreen()),
            icon: const Icon(Icons.lock_outline),
            label: const Text('Parents'),
          ),
        ),
        const Heading('Learn and Play', size: 42),
        const SizedBox(height: 16),
        Image.asset('assets/owl.png', height: 220),
        const SizedBox(height: 32),
        BigButton(
          'Make something',
          color: blue,
          onPressed: () => _open(context, const CraftScreen()),
        ),
        const SizedBox(height: 16),
        BigButton(
          '▶  Play',
          onPressed: () => _open(context, const PlayScreen()),
        ),
      ],
    );
  }
}
