import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService._();

  static const FlutterSecureStorage _storage =
      FlutterSecureStorage();

  static const String accessTokenKey = 'access_token';

  static const String refreshTokenKey = 'refresh_token';

  // ======================
  // Save Access Token
  // ======================

  static Future<void> saveAccessToken(
    String token,
  ) async {
    await _storage.write(
      key: accessTokenKey,
      value: token,
    );
  }

  // ======================
  // Get Access Token
  // ======================

  static Future<String?> getAccessToken() async {
    return await _storage.read(
      key: accessTokenKey,
    );
  }

  // ======================
  // Delete Access Token
  // ======================

  static Future<void> deleteAccessToken() async {
    await _storage.delete(
      key: accessTokenKey,
    );
  }

  // ======================
  // Clear Everything
  // ======================

  static Future<void> clear() async {
    await _storage.deleteAll();
  }
}