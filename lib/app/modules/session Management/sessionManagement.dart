import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String _userIdKey = 'userId';
  static const String _userTypeKey = 'userType';

  Future<void> saveUserSession(String userId, String userType) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userIdKey, userId);
    await prefs.setString(_userTypeKey, userType);
  }

  Future<Map<String, String?>> getUserSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_userIdKey);
    final userType = prefs.getString(_userTypeKey);
    return {'userId': userId, 'userType': userType};
  }

  Future<void> clearUserSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_userTypeKey);
  }
}
