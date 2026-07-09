import 'dart:math';

class FruitsRandomCharacters {
  final List<String> _characters = [
    'assets/fruits/apple.png',
    'assets/fruits/banana.png',
    'assets/fruits/black_currant.png',
    'assets/fruits/blueberry.png',
    'assets/fruits/boysenberry.png',
    'assets/fruits/cherry.png',
    'assets/fruits/coconut.png',
    'assets/fruits/grapes.png',
    'assets/fruits/lemon.png',
    'assets/fruits/mango.png',
    'assets/fruits/orange.png',
    'assets/fruits/pineapple.png',
    'assets/fruits/raspberry.png',
    'assets/fruits/strawberry.png',
    'assets/fruits/watermelon.png',
    'assets/fruits/white_currant.png',
  ];

  /// Returns a map where the key is the index of the correct character (0 to 3)
  /// and the value is a list of 4 unique character image paths.
  Map<int, List<String>> randomCharacters() {
    final Random random = Random();
    final List<String> selectedChars = [];
    final Map<int, List<String>> resultMap = {};

    while (selectedChars.length < 4) {
      final String char = _characters[random.nextInt(_characters.length)];
      if (!selectedChars.contains(char)) {
        selectedChars.add(char);
      }
    }

    // Select a random correct answer index (0 to 3)
    int correctIndex = random.nextInt(4);
    resultMap[correctIndex] = selectedChars;
    
    return resultMap;
  }
}
