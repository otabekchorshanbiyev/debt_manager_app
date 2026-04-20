import 'dart:convert';
import 'package:debt_manager_app/data/user/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static final LocalStorage _instance = LocalStorage._internal();

  LocalStorage._internal();

  factory LocalStorage() => _instance;

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<void> _saveData(String key, String value) async {
    final prefs = await _prefs;
    await prefs.setString(key, value);
  }

  Future<void> saveUserData(User user) async {
    String jsonString = jsonEncode(user.toJson()); // JSON string
    await _saveData('user', jsonString);
  }

  Future<User?> getUserData() async {
    final prefs = await _prefs;
    String? jsonString = prefs.getString('user');
    if (jsonString == null) return null; // User data mavjud emas
    Map<String, dynamic> userMap = jsonDecode(jsonString);
    return User.fromJson(userMap);
  }

  Future<void> removeUserData() async {
    final prefs = await _prefs;
    await prefs.remove('user');
  }

  Future<void> clearAll() async {
    final prefs = await _prefs;
    await prefs.clear();
  }
}
