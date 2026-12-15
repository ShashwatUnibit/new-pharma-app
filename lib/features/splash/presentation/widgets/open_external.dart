import 'package:url_launcher/url_launcher.dart';

/// Opens [uri] in another app. Returns false when nothing can handle it.
Future<bool> openExternal(Uri uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}
