import 'package:flutter/material.dart';
import 'package:space_launches/app.dart';
import 'package:space_launches/common/settings/settings_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.create();
  runApp(App(settings: settings));
}
