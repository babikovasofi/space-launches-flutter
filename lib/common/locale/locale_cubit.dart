import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_launches/common/settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._settings) : super(_settings.locale);

  final SettingsStorage _settings;

  void toggle() {
    final next = state.languageCode == 'en'
        ? const Locale('ru')
        : const Locale('en');
    emit(next);
    _settings.setLocale(next);
  }
}
