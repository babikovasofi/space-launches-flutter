import 'dart:async';
import 'dart:js_interop';

import 'package:space_launches/common/platform/export_result.dart';
import 'package:web/web.dart' as web;

Future<ExportResult> exportTextFile(String content, String fileName) async {
  web.HTMLAnchorElement? anchor;
  String? objectUrl;
  try {
    final blob = web.Blob(
      [content.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );
    objectUrl = web.URL.createObjectURL(blob);
    anchor = web.HTMLAnchorElement()
      ..href = objectUrl
      ..download = fileName;
    web.document.body?.appendChild(anchor);
    anchor.click();
    return const Downloaded();
  } catch (error) {
    return ExportFailed(error.toString());
  } finally {
    anchor?.remove();
    final url = objectUrl;
    if (url != null) {
      Timer(const Duration(seconds: 1), () => web.URL.revokeObjectURL(url));
    }
  }
}
