import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

final localStorageProvider = Provider<LocalStorage>((ref) {
  return LocalStorage();
});

class LocalStorage {
  static SharedPreferences? _prefs;

  Future<SharedPreferences> get prefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // Theme
  Future<void> setThemeMode(String mode) async {
    final p = await prefs;
    await p.setString(PrefKeys.themeMode, mode);
  }

  Future<String> getThemeMode() async {
    final p = await prefs;
    return p.getString(PrefKeys.themeMode) ?? 'system';
  }

  // Language
  Future<void> setLanguage(String lang) async {
    final p = await prefs;
    await p.setString(PrefKeys.language, lang);
  }

  Future<String> getLanguage() async {
    final p = await prefs;
    return p.getString(PrefKeys.language) ?? 'ar';
  }

  // Onboarding
  Future<void> setOnboardingDone(bool done) async {
    final p = await prefs;
    await p.setBool(PrefKeys.onboardingDone, done);
  }

  Future<bool> isOnboardingDone() async {
    final p = await prefs;
    return p.getBool(PrefKeys.onboardingDone) ?? false;
  }

  // User type
  Future<void> setUserType(String userType) async {
    final p = await prefs;
    await p.setString(PrefKeys.userType, userType);
  }

  Future<String?> getUserType() async {
    final p = await prefs;
    return p.getString(PrefKeys.userType);
  }

  // Login status
  Future<void> setLoggedIn(bool value) async {
    final p = await prefs;
    await p.setBool(PrefKeys.isLoggedIn, value);
  }

  Future<bool> isLoggedIn() async {
    final p = await prefs;
    return p.getBool(PrefKeys.isLoggedIn) ?? false;
  }

  // FCM
  Future<void> setFcmToken(String token) async {
    final p = await prefs;
    await p.setString(PrefKeys.fcmToken, token);
  }

  Future<String?> getFcmToken() async {
    final p = await prefs;
    return p.getString(PrefKeys.fcmToken);
  }

  // Location
  Future<void> setLocationEnabled(bool enabled) async {
    final p = await prefs;
    await p.setBool(PrefKeys.locationEnabled, enabled);
  }

  Future<bool> isLocationEnabled() async {
    final p = await prefs;
    return p.getBool(PrefKeys.locationEnabled) ?? false;
  }

  // Notifications
  Future<void> setNotificationsEnabled(bool enabled) async {
    final p = await prefs;
    await p.setBool(PrefKeys.notificationsEnabled, enabled);
  }

  Future<bool> isNotificationsEnabled() async {
    final p = await prefs;
    return p.getBool(PrefKeys.notificationsEnabled) ?? true;
  }

  // Generic getters/setters
  Future<void> setString(String key, String value) async {
    final p = await prefs;
    await p.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final p = await prefs;
    return p.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    final p = await prefs;
    await p.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    final p = await prefs;
    return p.getBool(key);
  }

  Future<void> setDouble(String key, double value) async {
    final p = await prefs;
    await p.setDouble(key, value);
  }

  Future<double?> getDouble(String key) async {
    final p = await prefs;
    return p.getDouble(key);
  }

  Future<void> setInt(String key, int value) async {
    final p = await prefs;
    await p.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    final p = await prefs;
    return p.getInt(key);
  }

  Future<void> remove(String key) async {
    final p = await prefs;
    await p.remove(key);
  }

  Future<void> clear() async {
    final p = await prefs;
    await p.clear();
  }
}
