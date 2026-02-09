import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _themeKey = "theme_mode";


  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF2E7D32),
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2E7D32),
        primary: const Color(0xFF2E7D32),
        secondary: const Color(0xFF66BB6A),
        background: const Color(0xFFF5F5F5),
        onPrimary: Colors.white,
        onSecondary: Colors.black,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Color(0xFF212121),
          fontFamily: 'Cairo',
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          color: Color(0xFF212121),
          fontFamily: 'Cairo',
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          color: Color(0xFF212121),
          fontFamily: 'Cairo',
        ),
      ),
      cardTheme: const CardThemeData(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        color: Colors.white,
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF2E7D32),
      colorScheme: ColorScheme.dark(
        primary: const Color(0xFF2E7D32),
        secondary: const Color(0xFF66BB6A),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontFamily: 'Cairo',
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          color: Colors.white,
          fontFamily: 'Cairo',
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          color: Colors.white70,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  
  static Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, mode.index);
  }

  
  static Future<ThemeMode> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final index = prefs.getInt(_themeKey);
    if (index != null) {
      return ThemeMode.values[index];
    }
    return ThemeMode.light; // الوضع الافتراضي
  }
}