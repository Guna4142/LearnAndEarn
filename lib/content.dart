class Letter {
  const Letter(this.letter, this.word, this.picture);
  final String letter;
  final String word;

  /// An emoji. Empty means the app draws the picture itself.
  final String picture;
}

const letters = <Letter>[
  Letter('A', 'Apple', '🍎'),
  Letter('B', 'Ball', '⚽'),
  Letter('C', 'Cat', '🐱'),
  Letter('D', 'Dog', '🐶'),
  Letter('E', 'Elephant', '🐘'),
  Letter('F', 'Fish', '🐟'),
  Letter('G', 'Grapes', '🍇'),
  Letter('H', 'House', '🏠'),
  Letter('I', 'Ice cream', '🍦'),
  Letter('J', 'Juice', '🧃'),
  Letter('K', 'Kite', '🪁'),
  Letter('L', 'Lion', '🦁'),
  Letter('M', 'Monkey', '🐵'),
  Letter('N', 'Nose', '👃'),
  Letter('O', 'Orange', '🍊'),
  Letter('P', 'Parrot', '🦜'),
  Letter('Q', 'Queen', '👸'),
  Letter('R', 'Rainbow', '🌈'),
  Letter('S', 'Sun', '☀️'),
  Letter('T', 'Tree', '🌳'),
  Letter('U', 'Umbrella', '☂️'),
  Letter('V', 'Van', '🚐'),
  Letter('W', 'Whale', '🐳'),
  Letter('X', 'Xylophone', ''),
  Letter('Y', 'Yo-yo', '🪀'),
  Letter('Z', 'Zebra', '🦓'),
];

class PaperModel {
  const PaperModel(this.name, this.asset, this.steps);
  final String name;
  final String asset;
  final List<String> steps;
}

const paperModels = <PaperModel>[
  PaperModel('Dog face', 'dog', [
    'Put the paper like a diamond. Fold the top down.',
    'Fold both corners down to make ears.',
    'Now you have two ears!',
    'Draw eyes and a nose. Woof!',
  ]),
  PaperModel('Four cups', 'cups', [
    'Fold corner to corner, both ways. Then open.',
    'Fold all four corners to the middle.',
    'Turn the paper over.',
    'Fold all four corners to the middle again.',
    'Fold it in half both ways. Then open.',
    'Put 2 fingers and 2 thumbs under the flaps. Push them together. Four cups!',
  ]),
];
