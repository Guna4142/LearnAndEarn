import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'logic.dart';

class Store {
  static const _progress = 'progress_v1';
  static const _pin = 'parent_pin_v1';

  static Future<Progress> load() async {
    final prefs = await SharedPreferences.getInstance();
    var progress = Progress();
    final text = prefs.getString(_progress);
    if (text != null) {
      try {
        progress = Progress.fromJson(jsonDecode(text) as Map<String, dynamic>);
      } catch (_) {
        // Damaged data: start again.
      }
    }
    progress.rollDay(dayKey(DateTime.now()));
    return progress;
  }

  static Future<void> save(Progress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progress, jsonEncode(progress.toJson()));
  }

  static Future<String?> pin() async =>
      (await SharedPreferences.getInstance()).getString(_pin);

  static Future<void> setPin(String pin) async =>
      (await SharedPreferences.getInstance()).setString(_pin, pin);
}
