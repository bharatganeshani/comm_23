import 'dart:async';
import 'dart:html' as html;
import 'dart:js_util' as js_util;

import 'maps_api_status.dart';

Future<void> loadGoogleMapsApi(String? apiKey) async {
  final key = apiKey?.trim();
  MapsApiStatus.isReady = false;
  MapsApiStatus.errorMessage = null;
  if (key == null || key.isEmpty) {
    MapsApiStatus.errorMessage = 'Add GOOGLE_MAPS_WEB_API_KEY to the project .env file, then restart the app.';
    return;
  }

  final completer = Completer<void>();
  final script = html.ScriptElement()
    ..src =
        'https://maps.googleapis.com/maps/api/js?key=${Uri.encodeQueryComponent(key)}'
    ..async = true;

  script.onLoad.first.then((_) {
    if (!completer.isCompleted) completer.complete();
  });
  script.onError.first.then((_) {
    if (!completer.isCompleted) {
      completer.completeError(
        StateError('Check the web Maps API key and its referrer restrictions.'),
      );
    }
  });

  html.document.head!.append(script);
  try {
    await completer.future.timeout(const Duration(seconds: 20));
    final google = js_util.getProperty(html.window, 'google');
    final maps = google == null ? null : js_util.getProperty(google, 'maps');
    if (maps == null) {
      throw StateError('Google Maps loaded without the maps JavaScript API.');
    }
    MapsApiStatus.isReady = true;
  } catch (error) {
    MapsApiStatus.errorMessage =
        'Google Maps could not load. Check the API key, Maps JavaScript API, and allowed web referrers. ($error)';
    rethrow;
  }
}
