import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/shop_model.dart';

const defaultAreaCenter = LatLng(12.9716, 77.5946);

class AreaMap extends StatelessWidget {
  const AreaMap({
    super.key,
    required this.center,
    required this.shops,
    this.zoom = 13.0,
    this.height = 300,
    this.onShopTap,
  });

  final LatLng center;
  final List<ShopModel> shops;
  final double zoom;
  final double height;
  final void Function(ShopModel)? onShopTap;

  @override
  Widget build(BuildContext context) {
    final shopsWithCoords = shops
        .where((s) => s.latitude != null && s.longitude != null)
        .toList();

    final markers = shopsWithCoords.map((shop) {
      return Marker(
        point: LatLng(shop.latitude!, shop.longitude!),
        width: 40,
        height: 40,
        child: GestureDetector(
          onTap: () => onShopTap?.call(shop),
          child: Icon(
            Icons.storefront,
            color: Theme.of(context).colorScheme.primary,
            size: 32,
          ),
        ),
      );
    }).toList();

    return SizedBox(
      height: height,
      child: FlutterMap(
        options: MapOptions(
          initialCenter: center,
          initialZoom: zoom,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
          ),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.localbiz',
          ),
          MarkerLayer(markers: markers),
          RichAttributionWidget(
            attributions: [
              TextSourceAttribution(
                'OpenStreetMap contributors',
                onTap: () => launchUrl(
                  Uri.parse('https://www.openstreetmap.org/copyright'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}