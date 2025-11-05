import 'package:task_app/core/network/cache_helper.dart';

class AuthUtils {
  static const String _tokenKey = 'auth_token';
  static const String _defaultToken =
      'dc079f920655b1fa318449f94781bd364d15cbf598107842319260cc53c29e96';

  /// Get the current authentication token
  static String getAuthToken() {
    String? cachedToken = CacheHelper.getData(key: _tokenKey);
    return cachedToken ?? _defaultToken;
  }

  /// Save a new authentication token
  static Future<void> saveAuthToken(String token) async {
    await CacheHelper.saveData(key: _tokenKey, value: token);
  }

  /// Clear the authentication token
  static Future<void> clearAuthToken() async {
    await CacheHelper.removeData(key: _tokenKey);
  }

  /// Check if user has a valid token (basic check)
  static bool hasValidToken() {
    String? token = CacheHelper.getData(key: _tokenKey);
    return token != null && token.isNotEmpty;
  }

  /// Get standard API headers with authentication
  static Map<String, String> getApiHeaders({String? customToken}) {
    String token = customToken ?? getAuthToken();
    return {
      "Content-Type": "application/json",
      "lang": "ar",
      "Authorization": "Bearer $token",
      "token": token,
    };
  }
}
