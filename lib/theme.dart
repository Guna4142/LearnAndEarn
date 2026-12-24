import 'package:flutter/material.dart';

const ink = Color(0xFF00105C);
const blue = Color(0xFF4355B9);
const orange = Color(0xFFA33D00);
const green = Color(0xFF1B6D2F);
const sky = Color(0xFFEAF6FF);
const mint = Color(0xFFBBF1C0);
const peach = Color(0xFFFFDBCB);
const cream = Color(0xFFFFF8EC);

/// A very large button for small fingers.
class BigButton extends StatelessWidget {
  const BigButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.color = orange,
  });
  final String label;
  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size.fromHeight(88),
        textStyle: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}

/// Page layout that fills the screen and scrolls on very small phones.
class KidPage extends StatelessWidget {
  const KidPage({
    super.key,
    required this.children,
    this.color = sky,
    this.back = false,
  });
  final List<Widget> children;
  final Color color;
  final bool back;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      appBar: back ? AppBar(backgroundColor: color) : null,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight - 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Heading extends StatelessWidget {
  const Heading(this.text, {super.key, this.size = 38});
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: TextAlign.center,
    style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, color: ink),
  );
}
