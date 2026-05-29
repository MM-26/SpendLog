import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Handles JWT token storage.
class TokenStorage {
  static const String _tokenKey = 'auth_token';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// Saves JWT token.
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Reads JWT token.
  Future<String?> readToken() async {
    return _storage.read(key: _tokenKey);
  }

  /// Deletes JWT token.
  Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }
}
