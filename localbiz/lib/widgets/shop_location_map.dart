import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'open_street_map_support.dart';

class ShopLocationMap extends StatelessWidget {
  const ShopLocationMap({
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
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final position = LatLng(latitude, longitude);

    return SizedBox(
      height: 200,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: position,
                initialZoom: 16,
                backgroundColor: colorScheme.surface,
              ),
              children: [
                openStreetMapTileLayer(isDark: isDark),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: position,
                      width: 44,
                      height: 48,
                      alignment: Alignment.bottomCenter,
                      child: Tooltip(
                        message: shopName,
                        child: Icon(
                          Icons.location_pin,
                          size: 42,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Positioned(
              right: 6,
              bottom: 6,
              child: OpenStreetMapAttribution(),
            ),
          ],
        ),
      ),
    );
  }
}
