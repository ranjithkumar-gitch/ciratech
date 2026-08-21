import 'package:url_launcher/url_launcher.dart';

/// Native platforms: OS-level intent/URL-scheme handling, no browser
/// user-activation restrictions to work around.
Future<bool> openMailto(Uri uri) => launchUrl(uri);

Future<bool> openExternalLink(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);
