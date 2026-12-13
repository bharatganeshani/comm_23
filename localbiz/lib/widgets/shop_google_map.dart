import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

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

    return SizedBox(
      height: 200,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(
            target: position,
            zoom: 16.0,
          ),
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