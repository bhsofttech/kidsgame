part of 'fruits_cubit.dart';

class FruitsState {
  FruitsState({
    this.options,
    this.correctIndex,
    this.health = 3,
    this.score = 0,
  });

  final List<String>? options;
  final int? correctIndex;
  final int health;
  final int score;

  FruitsState copyWith({
    List<String>? options,
    int? correctIndex,
    int? health,
    int? score,
  }) {
    return FruitsState(
      options: options ?? this.options,
      correctIndex: correctIndex ?? this.correctIndex,
      health: health ?? this.health,
      score: score ?? this.score,
    );
  }

  @override
  String toString() {
    return 'FruitsState{options: $options, correctIndex: $correctIndex, health: $health, score: $score}';
  }
}
