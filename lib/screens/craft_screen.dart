import 'package:flutter/material.dart';

import '../content.dart';
import '../theme.dart';
import '../voice.dart';

class CraftScreen extends StatelessWidget {
  const CraftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return KidPage(
      color: cream,
      back: true,
      children: [
        const Heading('Make something!'),
        const Heading('One square paper. No scissors. No glue.', size: 20),
        const Heading('Ask a grown-up to help you.', size: 20),
        const SizedBox(height: 24),
        for (final model in paperModels) ...[
          BigButton(
            model.name,
            color: blue,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => _StepsScreen(model)),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class _StepsScreen extends StatefulWidget {
  const _StepsScreen(this.model);
  final PaperModel model;

  @override
  State<_StepsScreen> createState() => _StepsScreenState();
}

class _StepsScreenState extends State<_StepsScreen> {
  int _step = 0;

  @override
  void initState() {
    super.initState();
    Voice.say(widget.model.steps.first);
  }

  @override
  void dispose() {
    Voice.stop();
    super.dispose();
  }

  void _show(int step) {
    setState(() => _step = step);
    Voice.say(widget.model.steps[step]);
  }

  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    final last = _step == model.steps.length - 1;
    return KidPage(
      color: cream,
      back: true,
      children: [
        Heading(model.name),
        Heading('Step ${_step + 1} of ${model.steps.length}', size: 20),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset('assets/${model.asset}_${_step + 1}.png'),
          ),
        ),
        const SizedBox(height: 16),
        Heading(model.steps[_step], size: 24),
        const SizedBox(height: 16),
        BigButton(
          last ? 'I made it!' : 'Next step',
          onPressed: last
              ? () => Navigator.pop(context)
              : () => _show(_step + 1),
        ),
        if (_step > 0)
          TextButton(
            onPressed: () => _show(_step - 1),
            child: const Text('Go back one step'),
          ),
      ],
    );
  }
}
