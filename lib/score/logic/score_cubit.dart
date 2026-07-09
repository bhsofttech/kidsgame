import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../storage/storage_base.dart';
import '../score.dart';

part 'score_state.dart';

class ScoreCubit extends Cubit<ScoreState> {
  ScoreCubit(this._storage) : super(const ScoreInitial()) {
    _readDataScore();
  }

  final StorageBase _storage;

  Future<void> _readDataScore() async {
    final result = Score(
      clockScore: await _storage.getScore(gameType: 'clock'),
      clockDateTime: await _storage.getScoreDateTime(gameType: 'clock'),
      abcdScore: await _storage.getScore(gameType: 'abcd'),
      abcdDateTime: await _storage.getScoreDateTime(gameType: 'abcd'),
      numbersScore: await _storage.getScore(gameType: 'numbers'),
      numbersDateTime: await _storage.getScoreDateTime(gameType: 'numbers'),
      fruitsScore: await _storage.getScore(gameType: 'fruits'),
      fruitsDateTime: await _storage.getScoreDateTime(gameType: 'fruits'),
    );
    emit(ScoreLoaded(result));
  }

  Future<void> saveScore({required String gameType, required int score}) async {
    final dateTimeNow = DateTime.now().toString().substring(0, 16);
    final readScore = await _storage.getScore(gameType: gameType);
    if (score > readScore) {
      await _storage.setScore(gameType: gameType, score: score);
      await _storage.setScoreDateTime(gameType: gameType, dateTime: dateTimeNow);
      await _readDataScore();
    }
  }

  Future<void> clearScore() async {
    for (var gameType in ['clock', 'abcd', 'numbers', 'fruits']) {
      await _storage.setScore(gameType: gameType, score: 0);
      await _storage.setScoreDateTime(gameType: gameType, dateTime: 'noData');
    }
    await _readDataScore();
  }
}
