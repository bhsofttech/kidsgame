import 'dart:math';

class AbcdRandomCharacters {
  final List<String> _characters = [
    'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
    'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'
  ];

  /// Returns a map where the key is the index of the correct character (0 to 3)
  /// and the value is a list of 4 unique characters.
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
