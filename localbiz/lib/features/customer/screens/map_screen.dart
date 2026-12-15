import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import 'dart:async';

import '../../../core/services/supabase_client.dart';
import '../../../core/services/interaction_service.dart';
import '../../../features/customer/widgets/category_chips.dart';
import '../../../features/customer/widgets/customer_search_bar.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../widgets/theme_switch.dart';
import '../../../features/support/support_screen.dart';
import '../../../shared/widgets/profile_tab.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../widgets/open_street_map_support.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen>
    with AutomaticKeepAliveClientMixin {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _searchQuery = '';

  bool _isLoading = true;
  List<ShopModel> _shops = [];
  Position? _userPosition;
  bool _locationPermissionDenied = false;

  final MapController _mapController = MapController();
  String? _selectedShopId;

  int _selectedNavIndex = 0;
  bool _mapReady = false;
  Timer? _mapLoadTimer;
  Timer? _shopRefreshTimer;

  static const List<String> _categories = [
    'All',
    'Stationery',
    'Footwear',
    'Food',
    'Grocery',
  ];

  static const LatLng _defaultCenter = LatLng(12.9716, 77.5946);

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadShops();
    _requestLocationPermission();
    _shopRefreshTimer = Timer.periodic(
      const Duration(seconds: 45),
      (_) => _loadShops(showLoading: false),
    );
    _mapLoadTimer = Timer(const Duration(seconds: 10), () {
      if (mounted && !_mapReady) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    _mapLoadTimer?.cancel();
    _shopRefreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
          ),
        );
        if (mounted) {
          setState(() => _userPosition = position);
          _animateToUserLocation();
        }
      } else {
        if (mounted) {
          setState(() => _locationPermissionDenied = true);
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() => _locationPermissionDenied = true);
      }
    }
  }

  void _animateToUserLocation() {
    if (_userPosition != null && _mapReady) {
      _mapController.move(
        LatLng(_userPosition!.latitude, _userPosition!.longitude),
        14,
      );
    }
  }

  Future<void> _loadShops({bool showLoading = true}) async {
    if (showLoading) setState(() => _isLoading = true);
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('is_active', true);

      if (!mounted) return;
      final shops = (response as List)
          .map((e) => ShopModel.fromMap(e as Map<String, dynamic>))
          .toList();
      setState(() {
        _shops = shops;
        _isLoading = false;
        if (_selectedShopId != null &&
            !_shops.any((shop) => shop.id == _selectedShopId)) {
          _selectedShopId = null;
        }
      });
    } catch (e) {
      if (!mounted) return;
      if (showLoading) setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load shops: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  void _onMarkerTap(ShopModel shop) {
    setState(() => _selectedShopId = shop.id);
  }

  void _onShopTap(ShopModel shop) {
    setState(() => _selectedShopId = null);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            ShopDetailScreen(shop: shop, customerId: widget.profile.id),
      ),
    );
  }

  List<ShopModel> get _filteredShops {
    var shops = _shops;
    if (_selectedCategory != 'All') {
      shops = shops
          .where(
            (s) => s.category.toLowerCase() == _selectedCategory.toLowerCase(),
          )
          .toList();
    }
    final q = _searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      shops = shops
          .where(
            (s) =>
                s.shopName.toLowerCase().contains(q) ||
                s.category.toLowerCase().contains(q),
          )
          .toList();
    }
    return shops;
  }

  void _onCategoryChanged(String category) {
    setState(() => _selectedCategory = category);
  }

  void _onSearchChanged(String query) {
    setState(() => _searchQuery = query);
  }

  void _onCloseShopCard() {
    setState(() => _selectedShopId = null);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final selectedShop = _selectedShopId != null
        ? _shops.firstWhere((s) => s.id == _selectedShopId)
        : null;

    // Show Profile tab when selected
    if (_selectedNavIndex == 3) {
      return Scaffold(
        body: SafeArea(child: ProfileTab(profile: widget.profile)),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _defaultCenter,
                initialZoom: 11,
                backgroundColor: colorScheme.surface,
                onMapReady: () {
                  _mapReady = true;
                  _mapLoadTimer?.cancel();
                  if (_userPosition != null) _animateToUserLocation();
                  if (mounted) setState(() {});
                },
                onTap: (_, __) => setState(() => _selectedShopId = null),
              ),
              children: [
                openStreetMapTileLayer(isDark: isDark),
                MarkerLayer(
                  markers: [
                    for (final shop in _filteredShops)
                      if (shop.latitude != null && shop.longitude != null)
                        Marker(
                          point: LatLng(shop.latitude!, shop.longitude!),
                          width: 48,
                          height: 52,
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => _onMarkerTap(shop),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Icon(
                                  Icons.location_pin,
                                  size: 46,
                                  color: _selectedShopId == shop.id
                                      ? Colors.deepOrange
                                      : Colors.redAccent,
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(bottom: 10),
                                  child: Icon(
                                    Icons.storefront_rounded,
                                    size: 17,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    if (_userPosition != null)
                      Marker(
                        point: LatLng(
                          _userPosition!.latitude,
                          _userPosition!.longitude,
                        ),
                        width: 24,
                        height: 24,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colorScheme.primary,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.my_location,
                              size: 12,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: Row(
                    children: [
                      Text(
                        'LocalBiz',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontFamily: 'Fraunces',
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: Icon(
                          Icons.refresh,
                          size: 22,
                          color: colorScheme.onSurface,
                        ),
                        onPressed: _isLoading ? null : _loadShops,
                        tooltip: 'Refresh shop locations',
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.help_outline,
                          size: 22,
                          color: colorScheme.onSurface,
                        ),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const SupportScreen(),
                          ),
                        ),
                        tooltip: 'Help',
                      ),
                      const SizedBox(width: 4),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 160),
                        child: const ThemeSwitch(),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: CustomerSearchBar(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    onSubmitted: (_) {},
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: CategoryChips(
                    categories: _categories,
                    selectedCategory: _selectedCategory,
                    onSelected: _onCategoryChanged,
                  ),
                ),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(top: 4, right: 14),
                    child: OpenStreetMapAttribution(),
                  ),
                ),
                if (_locationPermissionDenied)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: colorScheme.outline),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_off,
                            color: colorScheme.onSurfaceVariant,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Showing the default area. Allow location to centre the map on you.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    fontFamily: 'InstrumentSans',
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const Spacer(),
                if (!_mapReady)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        'The map is still loading. Check your internet connection.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontFamily: 'InstrumentSans',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                if (selectedShop != null) _buildShopCard(selectedShop),
                if (_filteredShops.isEmpty &&
                    !_isLoading &&
                    selectedShop == null)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        'No shops in this area. Move the map or zoom out.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontFamily: 'InstrumentSans',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: LoadingView(message: 'Loading shops...'),
                  ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              top: false,
              child: Container(
                margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  border: Border.all(color: colorScheme.outline),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BottomNavigationBar(
                    currentIndex: _selectedNavIndex,
                    onTap: (index) => setState(() => _selectedNavIndex = index),
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.map_outlined, size: 22),
                        activeIcon: Icon(Icons.map, size: 22),
                        label: 'Map',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.list_outlined, size: 22),
                        activeIcon: Icon(Icons.list, size: 22),
                        label: 'List',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.chat_bubble_outline, size: 22),
                        activeIcon: Icon(Icons.chat_bubble, size: 22),
                        label: 'Enquiries',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.person_outline_rounded, size: 22),
                        activeIcon: Icon(Icons.person_rounded, size: 22),
                        label: 'Profile',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopCard(ShopModel shop) {
    double? distanceKm;
    if (_userPosition != null &&
        shop.latitude != null &&
        shop.longitude != null) {
      distanceKm =
          Geolocator.distanceBetween(
            _userPosition!.latitude,
            _userPosition!.longitude,
            shop.latitude!,
            shop.longitude!,
          ) /
          1000;
    }

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outline, width: 0.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        shop.shopName,
                        style: textTheme.titleLarge?.copyWith(
                          fontFamily: 'Fraunces',
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TextButton(
                      onPressed: _onCloseShopCard,
                      style: TextButton.styleFrom(
                        foregroundColor: colorScheme.onSurfaceVariant,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Close',
                        style: textTheme.bodySmall?.copyWith(
                          fontFamily: 'InstrumentSans',
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${shop.category} · Hours not available · ${distanceKm != null ? '${distanceKm.toStringAsFixed(1)} km' : 'Distance unknown'}',
                  style: textTheme.bodySmall?.copyWith(
                    fontFamily: 'InstrumentSans',
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  shop.address.isNotEmpty
                      ? shop.address
                      : 'Address not provided',
                  style: textTheme.bodySmall?.copyWith(
                    fontFamily: 'InstrumentSans',
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (shop.description.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    shop.description.trim(),
                    style: textTheme.bodyMedium?.copyWith(
                      fontFamily: 'InstrumentSans',
                      color: colorScheme.onSurface,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: shop.contactNumber.isNotEmpty
                            ? () async {
                                final uri = Uri.parse(
                                  'tel:${shop.contactNumber}',
                                );
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(uri);
                                }
                              }
                            : null,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Call'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => Padding(
                            padding: EdgeInsets.only(
                              bottom: MediaQuery.of(context).viewInsets.bottom,
                              left: 20,
                              right: 20,
                              top: 20,
                            ),
                            child: _EnquirySheetContent(
                              shopId: shop.id,
                              vendorId: shop.ownerId,
                              customerId: widget.profile.id,
                              shopName: shop.shopName,
                            ),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Enquire'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EnquirySheetContent extends StatefulWidget {
  const _EnquirySheetContent({
    required this.shopId,
    required this.vendorId,
    required this.customerId,
    required this.shopName,
  });

  final String shopId;
  final String vendorId;
  final String customerId;
  final String shopName;

  @override
  State<_EnquirySheetContent> createState() => _EnquirySheetContentState();
}

class _EnquirySheetContentState extends State<_EnquirySheetContent> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final enquiryService = EnquiryService();
      final interactionService = InteractionService();

      await enquiryService.sendEnquiry(
        shopId: widget.shopId,
        vendorId: widget.vendorId,
        customerId: widget.customerId,
        message: _messageController.text.trim(),
        productId: null,
      );

      await interactionService.logInteraction(
        eventType: 'enquiry',
        shopId: widget.shopId,
        vendorId: widget.vendorId,
        productId: null,
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Enquiry sent to ${widget.shopName}'),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send enquiry: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Enquire at ${widget.shopName}',
            style: textTheme.titleLarge?.copyWith(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'General enquiry',
            style: textTheme.bodySmall?.copyWith(
              fontFamily: 'InstrumentSans',
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _messageController,
            maxLines: 4,
            maxLength: 500,
            style: TextStyle(
              color: colorScheme.onSurface,
              fontFamily: 'InstrumentSans',
            ),
            decoration: InputDecoration(
              hintText: 'Ask about stock, price or timing',
              hintStyle: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontFamily: 'InstrumentSans',
              ),
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colorScheme.outline),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colorScheme.outline),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colorScheme.error, width: 1.5),
              ),
              filled: true,
              fillColor: colorScheme.surface,
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Message is required';
              }
              if (v.trim().length < 10) {
                return 'Enter at least 10 characters so the shop knows what you need.';
              }
              if (v.trim().length > 500) {
                return 'Keep it under 500 characters.';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${_messageController.text.length}/500',
              style: textTheme.bodySmall?.copyWith(
                fontFamily: 'InstrumentSans',
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _isLoading
                      ? null
                      : () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                        )
                      : const Text('Send enquiry'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
