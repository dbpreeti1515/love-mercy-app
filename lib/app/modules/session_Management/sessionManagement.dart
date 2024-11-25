import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String _userIdKey = 'userId';
  static const String _userTypeKey = 'userType';
  static const String _userNameKey = 'userName';
  static const String _userGenderKey = 'userGender';

  Future<void> saveUserSession(String userId, String userType) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userIdKey, userId);
    await prefs.setString(_userTypeKey, userType);
  }
  /// Save user gender
  Future<void> saveUserDetail(String userGender, String userName) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userGenderKey, userGender);
    await prefs.setString(_userNameKey, userName);
  }



  Future<Map<String, String?>> getUserSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_userIdKey);
    final userType = prefs.getString(_userTypeKey);
    return {'userId': userId, 'userType': userType};
  }
  Future<Map<String,String?>> getUserDetail() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString(_userNameKey);
    final userGender = prefs.getString(_userGenderKey);
    return {'userName': userName, 'userGender': userGender};
  }

  Future<void> clearUserSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_userTypeKey);
    await prefs.remove(_userNameKey);
    await prefs.remove(_userGenderKey);
  }
}
