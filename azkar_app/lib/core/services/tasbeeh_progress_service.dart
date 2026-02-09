import 'package:shared_preferences/shared_preferences.dart';

class TasbeehProgressService {
  static Future<void> saveProgress(String category, String zekrId, int count) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _buildKey(category, zekrId);
    await prefs.setInt(key, count);
  }

  static Future<int> getProgress(String category, String zekrId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _buildKey(category, zekrId);
    return prefs.getInt(key) ?? 0;
  }

  static Future<void> resetProgress(String category, String zekrId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _buildKey(category, zekrId);
    await prefs.remove(key);
  }

  static String _buildKey(String category, String zekrId) {
    return 'progress_${category}_$zekrId';
  }
}