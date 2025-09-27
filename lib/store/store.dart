import 'package:shared_preferences/shared_preferences.dart';

class StoreStorage {
  static const String _usertypeKey = 'Usertype';

  /// Save tokens
  Future<void> F_savelogindata(String userType) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usertypeKey, userType);
  }

  Future<String?> F_getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_usertypeKey);
  }
}