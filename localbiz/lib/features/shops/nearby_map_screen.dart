import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/location_service.dart';
import '../../../core/services/maps_api_status.dart';
import '../../../features/support/support_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/shop_model.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../widgets/theme_switch.dart';

class NearbyMapScreen extends StatefulWidget {
  const NearbyMapScreen({super.key});

  @override
  State<NearbyMapScreen> createState() => _NearbyMapScreenState();
}

class _NearbyMapScreenState extends State<NearbyMapScreen> {
  final ShopService _shopService = ShopService();

  GoogleMapController? _mapController;
  Position? _currentPosition;
  bool _permissionGranted = false;
  bool _isLoading = false;
  Timer? _debounceTimer;
  int _requestId = 0;

  final Map<String, Marker> _markers = {};
  String? _statusMessage;
  bool _showDefaultBanner = false;
  String _searchQuery = '';
  Timer? _searchDebounceTimer;

  static const LatLng _defaultCenter = LatLng(12.9716, 77.5946);
  static const double _minZoomToLoad = 12.0;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchDebounceTimer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _initLocation() async {
    final position = await LocationService.getCurrentPosition();
    if (!mounted) return;

    if (position != null) {
      setState(() {
        _currentPosition = position;
        _permissionGranted = true;
      });
      _loadNearbyShops();
    } else {
      setState(() {
        _permissionGranted = false;
        _showDefaultBanner = true;
      });
    }
  }

  Future<void> _loadNearbyShops() async {
    if (_currentPosition == null) return;

    setState(() => _isLoading = true);

    try {
      final shops = await _shopService.getNearbyShops(
        userLat: _currentPosition!.latitude,
        userLng: _currentPosition!.longitude,
        maxDistanceKm: 10,
      );

      if (!mounted) return;

      final newMarkers = <String, Marker>{};
      for (final shop in shops) {
        if (shop.latitude != null && shop.longitude != null) {
          newMarkers[shop.id] = Marker(
            markerId: MarkerId(shop.id),
            position: LatLng(shop.latitude!, shop.longitude!),
            infoWindow: InfoWindow(
              title: shop.shopName,
              snippet: shop.category,
            ),
            onTap: () => _showShopBottomSheet(shop),
          );
        }
      }

      setState(() {
        _markers
          ..removeWhere((id, _) => !newMarkers.containsKey(id))
          ..addEntries(newMarkers.entries);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    if (_currentPosition != null) {
      _animateToCurrentLocation();
    }
  }

  void _animateToCurrentLocation() {
    if (_currentPosition == null || _mapController == null) return;
    _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(
            _currentPosition!.latitude,
            _currentPosition!.longitude,
          ),
          zoom: 14.0,
        ),
      ),
    );
  }

  void _onCameraIdle() async {
    if (_mapController == null) return;

    final currentZoom = await _mapController!.getZoomLevel();
    if (currentZoom < _minZoomToLoad) {
      if (!mounted) return;
      setState(() {
        _statusMessage = 'Zoom in to see shops nearby.';
        _markers.clear();
      });
      return;
    }

    if (!mounted) return;
    setState(() => _statusMessage = null);

    final LatLngBounds visibleRegion = await _mapController!.getVisibleRegion();
    _debouncedQueryShops(
      visibleRegion.southwest.latitude,
      visibleRegion.northeast.latitude,
      visibleRegion.southwest.longitude,
      visibleRegion.northeast.longitude,
    );
  }

  void _debouncedQueryShops(
    double south,
    double north,
    double west,
    double east,
  ) {
    _debounceTimer?.cancel();
    final thisRequestId = ++_requestId;

    _debounceTimer = Timer(const Duration(milliseconds: 400), () {
      _queryShopsInBounds(south, north, west, east, thisRequestId);
    });
  }

  Future<void> _queryShopsInBounds(
    double south,
    double north,
    double west,
    double east,
    int requestId,
  ) async {
    if (!mounted) return;
    if (requestId != _requestId) return;

    setState(() => _isLoading = true);

    try {
      final shops = await _shopService.getShopsInBounds(
        south: south,
        north: north,
        west: west,
        east: east,
      );

      if (!mounted || requestId != _requestId) return;

      final newMarkers = <String, Marker>{};
      for (final shop in shops) {
        if (shop.latitude != null && shop.longitude != null) {
          newMarkers[shop.id] = Marker(
            markerId: MarkerId(shop.id),
            position: LatLng(shop.latitude!, shop.longitude!),
            infoWindow: InfoWindow(
              title: shop.shopName,
              snippet: shop.category,
            ),
            onTap: () => _showShopBottomSheet(shop),
          );
        }
      }

      setState(() {
        _markers
          ..removeWhere((id, _) => !newMarkers.containsKey(id))
          ..addEntries(newMarkers.entries);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted || requestId != _requestId) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _searchByAddress(String address) async {
    if (address.trim().isEmpty) return;

    setState(() => _isLoading = true);
    _searchQuery = address;

    try {
      final geocoding = Geocoding();
      final position = await geocoding.locationFromAddress(address);
      if (position.isNotEmpty && mounted) {
        final place = position.first;
        final target = LatLng(place.latitude, place.longitude);

        if (_mapController != null) {
          _mapController!.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: target, zoom: 14.0),
            ),
          );
        }

        // Load shops near the searched location
        final shops = await _shopService.getNearbyShops(
          userLat: place.latitude,
          userLng: place.longitude,
          maxDistanceKm: 10,
        );

        if (!mounted) return;

        final newMarkers = <String, Marker>{};
        for (final shop in shops) {
          if (shop.latitude != null && shop.longitude != null) {
            newMarkers[shop.id] = Marker(
              markerId: MarkerId(shop.id),
              position: LatLng(shop.latitude!, shop.longitude!),
              infoWindow: InfoWindow(
                title: shop.shopName,
                snippet: shop.category,
              ),
              onTap: () => _showShopBottomSheet(shop),
            );
          }
        }

        setState(() {
          _markers
            ..removeWhere((id, _) => !newMarkers.containsKey(id))
            ..addEntries(newMarkers.entries);
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to search: $e')));
    }
  }

  void _debouncedSearch(String query) {
    _searchDebounceTimer?.cancel();
    _searchDebounceTimer = Timer(const Duration(milliseconds: 500), () {
      _searchByAddress(query);
    });
  }

  void _showShopBottomSheet(ShopModel shop) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ShopBottomSheet(
        shop: shop,
        onOpenInMaps: () => _openInMaps(shop),
        onViewDetails: () {
          Navigator.of(context).pop();
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ShopDetailScreen(shop: shop, customerId: ''),
            ),
          );
        },
      ),
    );
  }

  void _openInMaps(ShopModel shop) {
    final address = shop.address;
    if (address.isEmpty) return;
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}',
    );
    launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final LatLng initialPosition = _currentPosition != null
        ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
        : _defaultCenter;
    final initialCamera = CameraPosition(target: initialPosition, zoom: 14.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shops Nearby'),
        actions: [
          if (_currentPosition != null)
            IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: _animateToCurrentLocation,
              tooltip: 'Center on me',
            ),
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const SupportScreen())),
            tooltip: 'Ask Joe',
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 160),
            child: const ThemeSwitch(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by address or area...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() => _searchQuery = '');
                          _loadNearbyShops();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
              onChanged: _debouncedSearch,
              onSubmitted: _searchByAddress,
            ),
          ),
          Expanded(
            child: Stack(children: _buildStackChildren(context, initialCamera)),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildStackChildren(
    BuildContext context,
    CameraPosition initialCamera,
  ) {
    final cs = Theme.of(context).colorScheme;
    final children = <Widget>[
      if (kIsWeb && !MapsApiStatus.isReady)
        ColoredBox(
          color: cs.surface,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                MapsApiStatus.errorMessage ??
                    'Google Maps is not configured for this web app.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        )
      else
        GoogleMap(
          initialCameraPosition: initialCamera,
          onMapCreated: _onMapCreated,
          onCameraIdle: _onCameraIdle,
          markers: _markers.values.toSet(),
          myLocationEnabled: _permissionGranted,
          myLocationButtonEnabled: true,
          zoomControlsEnabled: false,
          mapToolbarEnabled: false,
        ),
    ];

    if (_showDefaultBanner) {
      children.add(
        Positioned(
          top: 16,
          left: 16,
          right: 16,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cs.errorContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.error),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_off),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Showing the default area. Allow location to centre the map on you.',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: cs.onErrorContainer),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_statusMessage != null) {
      children.add(
        Positioned(
          bottom: 100,
          left: 16,
          right: 16,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.outline),
              ),
              child: Text(
                _statusMessage!,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      );
    }

    if (_isLoading) {
      children.add(
        Positioned(
          top: 16,
          right: 16,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.outline),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Loading shops...',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_markers.isEmpty && !_isLoading && _statusMessage == null) {
      children.add(
        Positioned(
          bottom: 100,
          left: 16,
          right: 16,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.outline),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.store_mall_directory_outlined,
                    size: 48,
                    color: cs.onSurfaceVariant,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No shops in this area',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pan or zoom to find shops nearby.',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: cs.onSurfaceVariant),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return children;
  }
}

class _ShopBottomSheet extends StatelessWidget {
  const _ShopBottomSheet({
    required this.shop,
    required this.onOpenInMaps,
    required this.onViewDetails,
  });

  final ShopModel shop;
  final VoidCallback onOpenInMaps;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.storefront_rounded,
                    color: cs.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shop.shopName,
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(color: cs.onSurface),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        shop.category,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (shop.description.trim().isNotEmpty) ...[
              Text(
                shop.description.trim(),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: cs.onSurface),
              ),
              const SizedBox(height: 16),
            ],
            if (shop.address.isNotEmpty) ...[
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 18,
                    color: cs.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      shop.address,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: cs.onSurface),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            if (shop.contactNumber.isNotEmpty) ...[
              Row(
                children: [
                  Icon(
                    Icons.phone_outlined,
                    size: 18,
                    color: cs.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    shop.contactNumber,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: cs.onSurface),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: const Text('Open in Maps'),
                    onPressed: onOpenInMaps,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.storefront, size: 18),
                    label: const Text('View Details'),
                    onPressed: onViewDetails,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
