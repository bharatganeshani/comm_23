import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import '../core/services/maps_api_status.dart';

class ShopGoogleMap extends StatelessWidget {
  const ShopGoogleMap({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.shopName,
  });

  final double latitude;
  final double longitude;
  final String shopName;

  @override
  Widget build(BuildContext context) {
    final LatLng position = LatLng(latitude, longitude);

    if (kIsWeb && !MapsApiStatus.isReady) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            MapsApiStatus.errorMessage ?? 'Google Maps is not configured.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return SizedBox(
      height: 200,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(target: position, zoom: 16.0),
          markers: {
            Marker(
              markerId: MarkerId(shopName),
              position: position,
              infoWindow: InfoWindow(title: shopName),
            ),
          },
          zoomControlsEnabled: false,
          myLocationButtonEnabled: false,
          mapToolbarEnabled: false,
          onMapCreated: (controller) {},
        ),
      ),
    );
  }
}
