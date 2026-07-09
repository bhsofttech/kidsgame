import 'package:bloc/bloc.dart';

import '../fruits_game.dart';

part 'fruits_state.dart';

class FruitsCubit extends Cubit<FruitsState> {
  FruitsCubit(this._randomCharacters) : super(FruitsState()) {
    _gameStarted();
  }

  final FruitsRandomCharacters _randomCharacters;

  void _gameStarted() {
    final Map<int, List<String>> randomData = _randomCharacters.randomCharacters();
    final int correctIndex = randomData.keys.first;
    final List<String> options = randomData[correctIndex]!;
    
    emit(
      FruitsState(
        options: options,
        correctIndex: correctIndex,
        score: state.score,
        health: state.health,
      ),
    );
  }

  void answerTrue() {
    emit(state.copyWith(score: state.score + 10));
  }

  void answerFalse() {
    emit(state.copyWith(health: state.health - 1));
  }

  void nextStage() {
    _gameStarted();
  }

  void gameOver() {
    emit(state.copyWith(score: 0, health: 3));
    _gameStarted();
  }
}
