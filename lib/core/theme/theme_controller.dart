import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  ThemeController(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'theme_mode';

  late final Rx<ThemeMode> mode = _read().obs;

  ThemeMode _read() {
    final saved = _prefs.getString(_key);
    return ThemeMode.values.firstWhere(
      (m) => m.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  void setMode(ThemeMode value) {
    mode.value = value;
    Get.changeThemeMode(value);
    _prefs.setString(_key, value.name);
  }
}
