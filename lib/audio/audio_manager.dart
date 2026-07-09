import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();

  factory AudioManager() {
    return _instance;
  }

  AudioManager._internal();

  final AudioPlayer _sfxPlayer = AudioPlayer();

  bool _isMuted = false;

  void setMuted(bool isMuted) {
    _isMuted = isMuted;
  }

  Future<void> playClick() async {
    if (!_isMuted) {
      await _sfxPlayer.play(AssetSource('audio/click.wav'));
    }
  }

  Future<void> playSuccess() async {
    if (!_isMuted) {
      await _sfxPlayer.play(AssetSource('audio/success.wav'));
    }
  }

  Future<void> playFail() async {
    if (!_isMuted) {
      await _sfxPlayer.play(AssetSource('audio/fail.wav'));
    }
  }
}
