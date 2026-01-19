import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static late SharedPreferences _preferences;

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static Future<void> setLoginStatus(bool status) async {
    await _preferences.setBool("LogIn", status);
  }

  static Future<bool> getLoginStatus() async {
    return _preferences.getBool("LogIn") ?? false;
  }

  static Future<void> setDataList(
      String userId, String userType, String userName, String userEmail, String pass) async {
    await _preferences.setStringList("UserDetails", [userId, userType, userName, userEmail, pass]);
  }

  static Future<List<String>> getDataList() async {
    return _preferences.getStringList("UserDetails") ?? [];
  }

  static Future<void> setFirstSeenStatus(bool status) async {
    await _preferences.setBool("first_seen", status);
  }

  static Future<bool> getFirstSeenStatus() async {
    return _preferences.getBool("first_seen") ?? false;
  }

  static Future<void> setTicketUserId(String userId) async {
    await _preferences.setString("user_Id", userId);
  }

  static Future<String> getTicketUserId() async {
    return _preferences.getString("user_Id") ?? "";
  }
}
