import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage(this._preferences);

  final SharedPreferencesWithCache? _preferences;

  Future<void> _pending = Future<void>.value();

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

  Future<void> setThemeMode(ThemeMode themeMode) => _write(() async {
    final preferences = _preferences;
    if (preferences == null) return;
    try {
      await preferences.setString(
        _themeModeKey,
        themeMode == ThemeMode.dark ? 'dark' : 'light',
      );
    } catch (_) {
      return;
    }
  });

  Future<void> setLocale(Locale locale) => _write(() async {
    final preferences = _preferences;
    if (preferences == null) return;
    try {
      await preferences.setString(_localeKey, locale.languageCode);
    } catch (_) {
      return;
    }
  });

  Future<void> _write(Future<void> Function() action) {
    _pending = _pending.then((_) => action());
    return _pending;
  }
}
