part of 'settings_cubit.dart';

class SettingsState {
  SettingsState({
    this.isClockImageNumber,
    this.settingsPageChooseImage,
    this.selectedLanguage,
    this.isAudioMuted = false,
  });

  final bool? isClockImageNumber;
  final bool? settingsPageChooseImage;
  final String? selectedLanguage;
  final bool isAudioMuted;

  SettingsState copyWith({
    bool? isClockImageNumber,
    bool? settingsPageChooseImage,
    String? selectedLanguage,
    bool? isAudioMuted,
  }) {
    return SettingsState(
      isClockImageNumber: isClockImageNumber ?? this.isClockImageNumber,
      settingsPageChooseImage:
          settingsPageChooseImage ?? this.settingsPageChooseImage,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      isAudioMuted: isAudioMuted ?? this.isAudioMuted,
    );
  }
}
