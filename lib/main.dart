import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_launches/app.dart';
import 'package:space_launches/common/settings/settings_storage.dart';
import 'package:space_launches/features/launch/data/data_sources/local_launch_data_source.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.create();
  final localDataSource = LocalLaunchDataSource(SharedPreferencesAsync());
  runApp(App(settings: settings, localDataSource: localDataSource));
}
