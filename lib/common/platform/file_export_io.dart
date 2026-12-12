import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:space_launches/common/platform/export_result.dart';

Future<ExportResult> exportTextFile(String content, String fileName) async {
  final directory = await _targetDirectory();
  if (directory == null) return const NotSupported();
  try {
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(content);
    return SavedTo(file.path);
  } on FileSystemException catch (error) {
    return ExportFailed(error.message);
  } catch (error) {
    return ExportFailed(error.toString());
  }
}

Future<Directory?> _targetDirectory() async {
  try {
    return await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
  } on MissingPluginException {
    return _documentsDirectory();
  } on UnsupportedError {
    return _documentsDirectory();
  } catch (_) {
    return _documentsDirectory();
  }
}

Future<Directory?> _documentsDirectory() async {
  try {
    return await getApplicationDocumentsDirectory();
  } catch (_) {
    return null;
  }
}
