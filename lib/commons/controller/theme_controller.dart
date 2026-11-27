import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the current theme mode and persists the user's choice.
class ThemeController extends GetxController {
  static ThemeController get instance => Get.find();

  static const _prefsKey = 'theme_mode';

  final Rx<ThemeMode> themeMode = ThemeMode.dark.obs;

  bool get isDark => themeMode.value == ThemeMode.dark;

  @override
  void onInit() {
    super.onInit();
    _restore();
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    if (saved == ThemeMode.light.name) themeMode.value = ThemeMode.light;
    if (saved == ThemeMode.dark.name) themeMode.value = ThemeMode.dark;
  }

  Future<void> toggle() async {
    themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, themeMode.value.name);
  }
}
