// ignore_for_file: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:html' as html;

/// Web: Flutter's gesture-arena resolution can delay `onTap` past the
/// browser's brief user-activation window, so calling `launchUrl` from an
/// async handler is silently blocked (mailto/tel handoffs, and even
/// `window.open` new-tab navigation get treated as an unsolicited popup).
/// A real `<a>` element click is always honored, so we synthesize one.
Future<bool> _click(String href, String target) async {
  html.AnchorElement(href: href)
    ..target = target
    ..rel = 'noopener'
    ..click();
  return true;
}

Future<bool> openMailto(Uri uri) => _click(uri.toString(), '_self');

Future<bool> openExternalLink(Uri uri) => _click(uri.toString(), '_blank');
