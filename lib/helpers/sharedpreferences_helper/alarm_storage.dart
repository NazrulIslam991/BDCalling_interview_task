import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AlarmStorage {
  static const String alarmsKey = 'alarms';

  /// Save alarms to shared preferenced
  static Future<void> saveAlarms(List<Map<String, dynamic>> alarms) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String jsonString = jsonEncode(alarms);
      await prefs.setString(alarmsKey, jsonString);
    } catch (e) {
      //print("Error saving alarms: $e");
    }
  }

  /// Load alarms from shared preferences
  static Future<List<Map<String, dynamic>>> loadAlarms() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? jsonString = prefs.getString(alarmsKey);
      if (jsonString != null) {
        List<dynamic> jsonList = jsonDecode(jsonString);
        return jsonList.map((e) => Map<String, dynamic>.from(e)).toList();
      }
    } catch (e) {
      //print("Error loading alarms: $e");
    }
    return [];
  }
}
