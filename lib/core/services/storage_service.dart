import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';

class StorageService {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static late Box _box;

  static Future<void> initialize() async {
    _box = await Hive.openBox('app_storage');
  }

  // Secure Storage for sensitive data
  static Future<void> setSecure(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  static Future<String?> getSecure(String key) async {
    return await _secureStorage.read(key: key);
  }

  static Future<void> deleteSecure(String key) async {
    await _secureStorage.delete(key: key);
  }

  static Future<void> clearAllSecure() async {
    await _secureStorage.deleteAll();
  }

  // Regular Storage for non-sensitive data
  static Future<void> set(String key, dynamic value) async {
    await _box.put(key, value);
  }

  static T? get<T>(String key, [T? defaultValue]) {
    return _box.get(key, defaultValue: defaultValue);
  }

  static Future<void> delete(String key) async {
    await _box.delete(key);
  }

  static Future<void> clear() async {
    await _box.clear();
  }

  static bool containsKey(String key) {
    return _box.containsKey(key);
  }

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String biometricEnabledKey = 'biometric_enabled';
  static const String onboardingCompletedKey = 'onboarding_completed';
  static const String darkModeKey = 'dark_mode';
  static const String notificationSettingsKey = 'notification_settings';
  static const String locationPermissionKey = 'location_permission';
}