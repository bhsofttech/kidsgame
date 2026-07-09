import 'package:bloc/bloc.dart';

import '../../storage/storage_base.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._storage) : super(SettingsState()) {
    _readData();
  }

  final StorageBase _storage;

  Future<void> _readData() async {
    emit(
      SettingsState(
        isClockImageNumber: await _storage.getSettingsClockImage(),
        settingsPageChooseImage: await _storage.getSettingsClockImage(),
        selectedLanguage: await _storage.getSelectedLanguage(),
        isAudioMuted: await _storage.getIsAudioMuted(),
      ),
    );
  }

  void chooseImage(choose) {
    emit(state.copyWith(settingsPageChooseImage: choose));
  }

  Future<void> changeAudioMuted(bool isMuted) async {
    emit(state.copyWith(isAudioMuted: isMuted));
    await _storage.setIsAudioMuted(isMuted: isMuted);
  }

  Future<void> changeClockImage({required bool isClockImageNumber}) async {
    emit(
      state.copyWith(
        isClockImageNumber: isClockImageNumber,
      ),
    );
    await _storage.setSettingsClockImage(
      isClockImageNumber: isClockImageNumber,
    );
  }

  String clockImage() {
    if (state.isClockImageNumber!) {
      return 'assets/images/clock_numbers_turtle.png';
    } else {
      return 'assets/images/clock_turtle.png';
    }
  }

  Future<void> changeLanguage(String language) async {
    emit(state.copyWith(selectedLanguage: language));
    await _storage.setSelectedLanguage(language: language);
  }
}
