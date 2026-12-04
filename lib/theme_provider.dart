import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _nama = '';

  bool get isDarkMode => _themeMode == ThemeMode.dark;
  ThemeMode get themeMode => _themeMode;
  String get nama => _nama;

  static const String _themeKey = 'theme_key';
  static const String _namaKey = 'nama_key';

  ThemeProvider() {
    _loadTheme();
    loadNama();
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themeKey, isOn);
  }

  Future<void> loadNama() async {
    final prefs = await SharedPreferences.getInstance();

    _nama = prefs.getString(_namaKey) ?? '';

    notifyListeners();
  }

  Future<void> simpanNama(String nama) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_namaKey, nama);

    _nama = nama;
    notifyListeners();
  }
}