import 'dart:async';
import 'dart:html' as html;

Future<void> loadGoogleMapsApi(String? apiKey) async {
  final key = apiKey?.trim();
  if (key == null || key.isEmpty) return;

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
  await completer.future.timeout(const Duration(seconds: 20));
}
