import 'package:flutter_tts/flutter_tts.dart';

/// Reads text aloud with the phone's own voice. If the phone has no voice,
/// the app carries on silently.
class Voice {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> setUp() async {
    try {
      await _tts.setLanguage('en-IN');
      await _tts.setSpeechRate(0.4);
    } catch (_) {}
  }

  static Future<void> say(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  static Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
