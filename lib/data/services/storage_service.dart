import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Secure storage service for sensitive data
class StorageService {
  StorageService._();

  static StorageService? _instance;
  static StorageService get instance => _instance ??= StorageService._();

  late final FlutterSecureStorage _secureStorage;
  late final SharedPreferences _prefs;
  bool _initialized = false;

  /// Initialize storage
  Future<void> initialize() async {
    if (_initialized) return;

    _secureStorage = const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }

  // Secure Storage Methods (for sensitive data like tokens)

  /// Write secure value
  Future<void> writeSecure(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  /// Read secure value
  Future<String?> readSecure(String key) async {
    return _secureStorage.read(key: key);
  }

  /// Delete secure value
  Future<void> deleteSecure(String key) async {
    await _secureStorage.delete(key: key);
  }

  /// Delete all secure values
  Future<void> deleteAllSecure() async {
    await _secureStorage.deleteAll();
  }

  // SharedPreferences Methods (for non-sensitive data)

  /// Write string
  Future<bool> writeString(String key, String value) {
    return _prefs.setString(key, value);
  }

  /// Read string
  String? readString(String key) {
    return _prefs.getString(key);
  }

  /// Write bool
  Future<bool> writeBool(String key, {required bool value}) {
    return _prefs.setBool(key, value);
  }

  /// Read bool
  bool? readBool(String key) {
    return _prefs.getBool(key);
  }

  /// Write int
  Future<bool> writeInt(String key, int value) {
    return _prefs.setInt(key, value);
  }

  /// Read int
  int? readInt(String key) {
    return _prefs.getInt(key);
  }

  /// Write JSON object
  Future<bool> writeJson(String key, Map<String, dynamic> value) {
    return _prefs.setString(key, jsonEncode(value));
  }

  /// Read JSON object
  Map<String, dynamic>? readJson(String key) {
    final jsonStr = _prefs.getString(key);
    if (jsonStr == null) return null;
    return jsonDecode(jsonStr) as Map<String, dynamic>;
  }

  /// Remove key
  Future<bool> remove(String key) {
    return _prefs.remove(key);
  }

  /// Clear all preferences
  Future<bool> clearAll() {
    return _prefs.clear();
  }
}
