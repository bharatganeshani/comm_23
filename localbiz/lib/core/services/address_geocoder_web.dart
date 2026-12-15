import 'dart:async';
import 'dart:js' as js;

import 'address_geocoder.dart';
import 'maps_api_status.dart';

Future<GeoCoordinates?> geocodeAddressInBrowser(String address) async {
  if (!MapsApiStatus.isReady || address.trim().isEmpty) return null;

  try {
    final google = js.context['google'] as js.JsObject?;
    final maps = google?['maps'] as js.JsObject?;
    final constructor = maps?['Geocoder'];
    if (constructor == null) return null;

    final geocoder = js.JsObject(constructor);
    final completer = Completer<GeoCoordinates?>();
    geocoder.callMethod('geocode', [
      js.JsObject.jsify({'address': address.trim()}),
      js.allowInterop((dynamic results, dynamic status) {
        if (completer.isCompleted) return;
        try {
          if (status != 'OK' || results == null || results.length == 0) {
            completer.complete(null);
            return;
          }
          final result = results[0];
          final geometry = result['geometry'];
          final locationType = geometry['location_type'] as String?;
          if (locationType != 'ROOFTOP' &&
              locationType != 'RANGE_INTERPOLATED') {
            completer.complete(null);
            return;
          }
          final location = geometry['location'];
          final latitude = location.callMethod('lat') as num;
          final longitude = location.callMethod('lng') as num;
          completer.complete(
            GeoCoordinates(latitude.toDouble(), longitude.toDouble()),
          );
        } catch (error) {
          completer.completeError(error);
        }
      }),
    ]);
    return await completer.future.timeout(const Duration(seconds: 15));
  } catch (_) {
    return null;
  }
}
