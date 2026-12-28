import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/open_street_map_geocoding.dart';
import '../../../core/services/location_service.dart';
import '../../../features/support/support_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/shop_model.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../widgets/theme_switch.dart';
import '../../../widgets/open_street_map_support.dart';
import '../../../l10n/app_localizations.dart';

class NearbyMapScreen extends StatefulWidget {
  const NearbyMapScreen({super.key});

  @override
  State<NearbyMapScreen> createState() => _NearbyMapScreenState();
}

class _NearbyMapScreenState extends State<NearbyMapScreen> {
  final ShopService _shopService = ShopService();

  final MapController _mapController = MapController();
  final OpenStreetMapGeocoding _geocoding = OpenStreetMapGeocoding();
  Position? _currentPosition;
  bool _permissionGranted = false;
  bool _isLoading = false;
  Timer? _debounceTimer;
  int _requestId = 0;

  final Map<String, ShopModel> _visibleShops = {};
  bool _mapReady = false;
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
    _mapController.dispose();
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
      _animateToCurrentLocation();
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

      setState(() {
        _visibleShops
          ..clear()
          ..addEntries(
            shops
                .where(
                  (shop) => shop.latitude != null && shop.longitude != null,
                )
                .map((shop) => MapEntry(shop.id, shop)),
          );
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  void _onMapReady() {
    _mapReady = true;
    if (_currentPosition != null) {
      _animateToCurrentLocation();
    }
    _onCameraIdle();
  }

  void _animateToCurrentLocation() {
    if (_currentPosition == null || !_mapReady) return;
    _mapController.move(
      LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
      14,
    );
  }

  void _onCameraIdle() {
    if (!_mapReady) return;

    final camera = _mapController.camera;
    if (camera.zoom < _minZoomToLoad) {
      if (!mounted) return;
      setState(() {
        _statusMessage = AppLocalizations.of(context).mapZoomPrompt;
        _visibleShops.clear();
      });
      return;
    }

    if (!mounted) return;
    setState(() => _statusMessage = null);

    final visibleRegion = camera.visibleBounds;
    _debouncedQueryShops(
      visibleRegion.south,
      visibleRegion.north,
      visibleRegion.west,
      visibleRegion.east,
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

      setState(() {
        _visibleShops
          ..clear()
          ..addEntries(
            shops
                .where(
                  (shop) => shop.latitude != null && shop.longitude != null,
                )
                .map((shop) => MapEntry(shop.id, shop)),
          );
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
      final target = await _geocoding.search(
        address,
        near: _currentPosition == null
            ? null
            : LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
      );
      if (target != null && mounted) {
        _mapController.move(target, 14);

        // Load shops near the searched location
        final shops = await _shopService.getNearbyShops(
          userLat: target.latitude,
          userLng: target.longitude,
          maxDistanceKm: 10,
        );

        if (!mounted) return;

        setState(() {
          _visibleShops
            ..clear()
            ..addEntries(
              shops
                  .where(
                    (shop) => shop.latitude != null && shop.longitude != null,
                  )
                  .map((shop) => MapEntry(shop.id, shop)),
            );
          _isLoading = false;
        });
      } else if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).mapNoLocation)),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).commonOperationFailed)),
      );
    }
  }

  void _debouncedSearch(String query) {
    _searchDebounceTimer?.cancel();
    _searchDebounceTimer = Timer(const Duration(milliseconds: 1200), () {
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
              builder: (_) => ShopDetailScreen(shop: shop),
            ),
          );
        },
      ),
    );
  }

  void _openInMaps(ShopModel shop) {
    final address = shop.address;
    if (address.isEmpty) return;
    final uri = shop.latitude != null && shop.longitude != null
        ? Uri.parse(
            'https://www.openstreetmap.org/?mlat=${shop.latitude}&mlon=${shop.longitude}#map=17/${shop.latitude}/${shop.longitude}',
          )
        : Uri.parse(
            'https://www.openstreetmap.org/search?query=${Uri.encodeComponent(address)}',
          );
    launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final LatLng initialPosition = _currentPosition != null
        ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
        : _defaultCenter;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mapShopsNearby),
        actions: [
          if (_currentPosition != null)
            IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: _animateToCurrentLocation,
              tooltip: l10n.mapCenterOnMe,
            ),
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const SupportScreen())),
            tooltip: l10n.supportAskJoe,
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
                hintText: l10n.mapSearchAddress,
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
              onSubmitted: (value) {
                _searchDebounceTimer?.cancel();
                _searchByAddress(value);
              },
            ),
          ),
          Expanded(
            child: Stack(
              children: _buildStackChildren(context, initialPosition),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildStackChildren(
    BuildContext context,
    LatLng initialPosition,
  ) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final children = <Widget>[
      FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: initialPosition,
          initialZoom: 14,
          minZoom: 3,
          maxZoom: 19,
          backgroundColor: cs.surface,
          onMapReady: _onMapReady,
          onMapEvent: (event) {
            if (event is MapEventMoveEnd) _onCameraIdle();
          },
        ),
        children: [
          openStreetMapTileLayer(isDark: isDark),
          MarkerLayer(
            markers: [
              for (final shop in _visibleShops.values)
                if (shop.latitude != null && shop.longitude != null)
                  Marker(
                    point: LatLng(shop.latitude!, shop.longitude!),
                    width: 46,
                    height: 50,
                    alignment: Alignment.bottomCenter,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _showShopBottomSheet(shop),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.location_pin,
                            color: Colors.redAccent,
                            size: 44,
                          ),
                          const Padding(
                            padding: EdgeInsets.only(bottom: 10),
                            child: Icon(
                              Icons.storefront_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              if (_currentPosition != null && _permissionGranted)
                Marker(
                  point: LatLng(
                    _currentPosition!.latitude,
                    _currentPosition!.longitude,
                  ),
                  width: 24,
                  height: 24,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: cs.primary, width: 3),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.my_location,
                        size: 12,
                        color: cs.primary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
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
                      l10n.mapLocationPrompt,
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
                    l10n.listSearching,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_visibleShops.isEmpty && !_isLoading && _statusMessage == null) {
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
                    l10n.mapNoShopsNearby,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.mapPanZoomPrompt,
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
    final l10n = AppLocalizations.of(context);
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
                    label: Text(l10n.mapOpenMaps),
                    onPressed: onOpenInMaps,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.storefront, size: 18),
                    label: Text(l10n.mapViewDetails),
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
