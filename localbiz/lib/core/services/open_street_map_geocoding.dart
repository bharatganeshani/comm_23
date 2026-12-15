import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class OpenStreetMapGeocoding {
  static const _baseUrl = 'photon.komoot.io';
  static const _timeout = Duration(seconds: 12);

  Future<LatLng?> search(String query, {LatLng? near}) async {
    final cleanedQuery = query.trim();
    if (cleanedQuery.isEmpty) return null;

    final uri = Uri.https(_baseUrl, '/api/', {
      'q': cleanedQuery,
      'limit': '1',
      if (near != null) 'lat': near.latitude.toString(),
      if (near != null) 'lon': near.longitude.toString(),
    });
    final response = await http.get(uri).timeout(_timeout);
    if (response.statusCode != 200) return null;

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final features = body['features'] as List<dynamic>?;
    if (features == null || features.isEmpty) return null;

    final feature = features.first as Map<String, dynamic>;
    final geometry = feature['geometry'] as Map<String, dynamic>?;
    final coordinates = geometry?['coordinates'] as List<dynamic>?;
    if (coordinates == null || coordinates.length < 2) return null;

    final longitude = (coordinates[0] as num).toDouble();
    final latitude = (coordinates[1] as num).toDouble();
    return LatLng(latitude, longitude);
  }

  Future<String?> reverse(double latitude, double longitude) async {
    final uri = Uri.https(_baseUrl, '/reverse', {
      'lat': latitude.toString(),
      'lon': longitude.toString(),
      'limit': '1',
    });
    final response = await http.get(uri).timeout(_timeout);
    if (response.statusCode != 200) return null;

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final features = body['features'] as List<dynamic>?;
    if (features == null || features.isEmpty) return null;

    final feature = features.first as Map<String, dynamic>;
    final properties = feature['properties'] as Map<String, dynamic>?;
    if (properties == null) return null;

    final addressParts = <String?>[
      properties['housenumber'] as String?,
      properties['street'] as String?,
      properties['district'] as String?,
      properties['city'] as String?,
      properties['state'] as String?,
      properties['postcode'] as String?,
      properties['country'] as String?,
    ];
    final address = addressParts
        .whereType<String>()
        .map((part) => part.trim())
        .where((part) => part.isNotEmpty)
        .toSet()
        .join(', ');
    return address.isEmpty ? null : address;
  }
}
