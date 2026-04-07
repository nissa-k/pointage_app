import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _key = "isDark";

  static final ValueNotifier<bool> isDarkMode = ValueNotifier(true);

  // Charger le thème
  static Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool(_key) ?? true;
  }

  // Changer le thème
  static Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = !isDarkMode.value;
    await prefs.setBool(_key, isDarkMode.value);
  }
}