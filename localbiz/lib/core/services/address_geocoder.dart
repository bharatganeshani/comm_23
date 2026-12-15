import 'address_geocoder_stub.dart'
    if (dart.library.html) 'address_geocoder_web.dart'
    as implementation;

class GeoCoordinates {
  const GeoCoordinates(this.latitude, this.longitude);

  final double latitude;
  final double longitude;
}

Future<GeoCoordinates?> geocodeAddressInBrowser(String address) =>
    implementation.geocodeAddressInBrowser(address);
