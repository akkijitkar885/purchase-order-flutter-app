import 'package:flutter/material.dart';

class ThemeController {
  static ValueNotifier<ThemeMode> themeNotifier =
  ValueNotifier(ThemeMode.light);

  static void setLight() {
    themeNotifier.value = ThemeMode.light;
  }

  static void setDark() {
    themeNotifier.value = ThemeMode.dark;
  }
}