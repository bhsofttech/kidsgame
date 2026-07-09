import 'package:bloc/bloc.dart';

import '../abcd_game.dart';

part 'abcd_state.dart';

class AbcdCubit extends Cubit<AbcdState> {
  AbcdCubit(this._randomCharacters) : super(AbcdState()) {
    _gameStarted();
  }

  final AbcdRandomCharacters _randomCharacters;

  void _gameStarted() {
    final Map<int, List<String>> randomData = _randomCharacters.randomCharacters();
    final int correctIndex = randomData.keys.first;
    final List<String> options = randomData[correctIndex]!;
    
    emit(
      AbcdState(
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
