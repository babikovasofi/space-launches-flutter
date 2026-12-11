import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage(this._preferences);

  final SharedPreferencesWithCache? _preferences;

  static const String _themeModeKey = 'theme_mode';
  static const String _localeKey = 'locale';

  static const Set<String> keys = {_themeModeKey, _localeKey};

  static Future<SettingsStorage> create() async {
    try {
      return SettingsStorage(
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(
            allowList: keys,
          ),
        ),
      );
    } catch (_) {
      return SettingsStorage(null);
    }
  }

  ThemeMode get themeMode {
    try {
      return _preferences?.getString(_themeModeKey) == 'dark'
          ? ThemeMode.dark
          : ThemeMode.light;
    } on TypeError {
      return ThemeMode.light;
    }
  }

  Locale get locale {
    try {
      return _preferences?.getString(_localeKey) == 'en'
          ? const Locale('en')
          : const Locale('ru');
    } on TypeError {
      return const Locale('ru');
    }
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    try {
      await _preferences?.setString(
        _themeModeKey,
        themeMode == ThemeMode.dark ? 'dark' : 'light',
      );
    } catch (_) {
      return;
    }
  }

  Future<void> setLocale(Locale locale) async {
    try {
      await _preferences?.setString(_localeKey, locale.languageCode);
    } catch (_) {
      return;
    }
  }
}
