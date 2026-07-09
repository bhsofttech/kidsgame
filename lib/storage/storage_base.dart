abstract class StorageBase {
  Future<void> initial();

  Future<int> getScore({required String gameType});
  Future<void> setScore({required String gameType, required int score});

  Future<String> getScoreDateTime({required String gameType});
  Future<void> setScoreDateTime({required String gameType, required String dateTime});

  Future<bool> getSettingsClockImage();
  Future<void> setSettingsClockImage({required bool isClockImageNumber});

  Future<String> getSelectedLanguage();
  Future<void> setSelectedLanguage({required String language});

  Future<bool> getIsAudioMuted();
  Future<void> setIsAudioMuted({required bool isMuted});
}
