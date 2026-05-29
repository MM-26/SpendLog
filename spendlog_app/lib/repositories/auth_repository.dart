import 'package:dio/dio.dart';
import '../core/api/api_client.dart';
import '../core/api/api_constants.dart';
import '../core/auth/token_storage.dart';
import '../models/current_user.dart';
import 'dart:convert';

/// Handles authentication API operations.
class AuthRepository {
  final ApiClient _apiClient;

  final TokenStorage _tokenStorage;

  /// Creates auth repository.
  AuthRepository(this._apiClient, this._tokenStorage);

  /// Logs in a user.
  Future<void> login({
    required String username,
    required String password,
  }) async {
    Response<dynamic> response = await _apiClient.dio.post(
      ApiConstants.login,
      data: {'username': username, 'password': password},
    );

    String token = response.data['token'] as String;

    await _tokenStorage.saveToken(token);
  }

  /// Registers a new user.
  Future<void> register({
    required String username,
    required String password,
  }) async {
    Response<dynamic> response = await _apiClient.dio.post(
      ApiConstants.register,
      data: {'username': username, 'password': password},
    );

    String token = response.data['token'] as String;

    await _tokenStorage.saveToken(token);
  }

  /// Logs out the current user.
  Future<void> logout() async {
    await _tokenStorage.clearToken();
  }

  /// Gets stored JWT token.
  Future<String?> getToken() async {
    return _tokenStorage.readToken();
  }

  /// Gets current logged in user.
Future<CurrentUser?> getCurrentUser() async {
  String? token =
      await _tokenStorage.readToken();

  if (token == null ||
      token.isEmpty) {
    return null;
  }

  try {
    final parts = token.split('.');

    if (parts.length != 3) {
      return null;
    }

    String normalized =
        base64Url.normalize(parts[1]);

    final payload =
        utf8.decode(
      base64Url.decode(normalized),
    );

    final Map<String, dynamic>
    json =
        jsonDecode(payload);

    final username =
        json[
          'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name'
        ]
            as String?;

    if (username == null) {
      return null;
    }

    return CurrentUser(
      username: username,
    );
  } catch (_) {
    return null;
  }
}
}
