import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model.dart';
import '../../models/captain_model.dart';

class AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;

  AuthLocalDataSource(this._secureStorage, this._prefs);

  static const _tokenKey = 'auth_token';
  static const _userTypeKey = 'user_type';
  static const _userDataKey = 'user_data';
  static const _captainDataKey = 'captain_data';
  static const _isLoggedInKey = 'is_logged_in';

  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return _secureStorage.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: _tokenKey);
  }

  Future<void> saveUserType(String userType) async {
    await _prefs.setString(_userTypeKey, userType);
  }

  Future<String?> getUserType() async {
    return _prefs.getString(_userTypeKey);
  }

  Future<void> saveUserData(UserModel user) async {
    await _prefs.setString(_userDataKey, jsonEncode(user.toJson()));
  }

  Future<UserModel?> getUserData() async {
    final data = _prefs.getString(_userDataKey);
    if (data == null) return null;
    try {
      return UserModel.fromJson(jsonDecode(data) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCaptainData(CaptainModel captain) async {
    await _prefs.setString(_captainDataKey, jsonEncode(captain.toJson()));
  }

  Future<CaptainModel?> getCaptainData() async {
    final data = _prefs.getString(_captainDataKey);
    if (data == null) return null;
    try {
      return CaptainModel.fromJson(jsonDecode(data) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(_isLoggedInKey, value);
  }

  Future<bool> isLoggedIn() async {
    return _prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userTypeKey);
    await _prefs.remove(_userDataKey);
    await _prefs.remove(_captainDataKey);
    await _prefs.remove(_isLoggedInKey);
  }
}
