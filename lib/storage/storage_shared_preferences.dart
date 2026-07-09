import 'package:shared_preferences/shared_preferences.dart';

import 'storage_base.dart';

class StorageSharedPreferences extends StorageBase {
  StorageSharedPreferences() {
    initial();
  }

  final Future<SharedPreferences> _storage = SharedPreferences.getInstance();

  @override
  Future<void> initial() async {
    final SharedPreferences storage = await _storage;

    for (var gameType in ['clock', 'abcd', 'numbers']) {
      if (!storage.containsKey('score_$gameType')) {
        await storage.setInt('score_$gameType', 0);
        await storage.setString('scoreDateTime_$gameType', 'noData');
      }
    }
    if (!storage.containsKey('isClockImageNumber')) {
      await storage.setBool('isClockImageNumber', true);
    }
  }

  @override
  Future<int> getScore({required String gameType}) async {
    final SharedPreferences storage = await _storage;
    final int result = storage.getInt('score_$gameType') ?? 0;
    return result;
  }

  @override
  Future<void> setScore({required String gameType, required int score}) async {
    final SharedPreferences storage = await _storage;
    await storage.setInt('score_$gameType', score);
  }

  @override
  Future<String> getScoreDateTime({required String gameType}) async {
    final SharedPreferences storage = await _storage;
    final String result = storage.getString('scoreDateTime_$gameType') ?? 'noData';
    return result;
  }

  @override
  Future<void> setScoreDateTime({required String gameType, required String dateTime}) async {
    final SharedPreferences storage = await _storage;
    await storage.setString('scoreDateTime_$gameType', dateTime);
  }

  @override
  Future<bool> getSettingsClockImage() async {
    final SharedPreferences storage = await _storage;
    final bool result = storage.getBool('isClockImageNumber') ?? true;
    return result;
  }

  @override
  Future<void> setSettingsClockImage({required bool isClockImageNumber}) async {
    final SharedPreferences storage = await _storage;
    await storage.setBool('isClockImageNumber', isClockImageNumber);
  }

  @override
  Future<String> getSelectedLanguage() async {
    final SharedPreferences storage = await _storage;
    final String result = storage.getString('selectedLanguage') ?? 'en';
    return result;
  }
  
  @override
  Future<void> setSelectedLanguage({required String language}) async {
    final SharedPreferences storage = await _storage;
    await storage.setString('selectedLanguage', language);
  }

  @override
  Future<bool> getIsAudioMuted() async {
    final SharedPreferences storage = await _storage;
    return storage.getBool('isAudioMuted') ?? false;
  }

  @override
  Future<void> setIsAudioMuted({required bool isMuted}) async {
    final SharedPreferences storage = await _storage;
    await storage.setBool('isAudioMuted', isMuted);
  }
}
