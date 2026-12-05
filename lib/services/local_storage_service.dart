import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lume/constants/storage_keys.dart';

class LocalStorageService {
  final SharedPreferences prefs;

  LocalStorageService(this.prefs);

  // Theme
  Future<void> setThemeMode(ThemeMode mode) async {
    await prefs.setString(
      StorageKeys.themeMode,
      mode.name, // light / dark / system
    );
  }

  ThemeMode getThemeMode() {
    final value = prefs.getString(StorageKeys.themeMode);
    return ThemeMode.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ThemeMode.light,
    );
  }

  // Language
  Future<void> setLanguage(String code) async {
    await prefs.setString(StorageKeys.languageCode, code);
  }

  String getLanguage() {
    return prefs.getString(StorageKeys.languageCode) ?? 'en';
  }

  // Onboarding
  Future<void> setOnboardingCompleted(bool completed) async {
    await prefs.setBool(StorageKeys.onboardingCompleted, completed);
  }

  bool isOnboardingCompleted() {
    return prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
  }
}
