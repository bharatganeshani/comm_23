import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'dart:async';

import '../../../core/services/supabase_client.dart';
import '../../../core/utils/formatters.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/session/session_controller.dart';
import '../../../features/customer/widgets/category_chips.dart';
import '../../../features/customer/widgets/customer_search_bar.dart';
import '../../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../../features/enquiries/screens/customer_enquiries_screen.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/shops/screens/shop_list_screen.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../models/offer_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/offer_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../widgets/theme_switch.dart';
import '../../../features/support/support_screen.dart';
import '../../../shared/widgets/profile_tab.dart';
import '../../../widgets/open_street_map_support.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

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
  bool _isLoadingOffers = true;
  String? _offersError;
  List<OfferModel> _offers = [];
  Position? _userPosition;
  bool _locationPermissionDenied = false;

  UserProfile get _profile => context.read<SessionController>().profile!;

  final MapController _mapController = MapController();
  final OfferService _offerService = OfferService();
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
    _loadOffers();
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
          if (!_shops.any(_hasMapLocation)) _animateToUserLocation();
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

  bool _hasMapLocation(ShopModel shop) {
    final latitude = shop.latitude;
    final longitude = shop.longitude;
    return latitude != null &&
        longitude != null &&
        latitude.isFinite &&
        longitude.isFinite &&
        latitude >= -90 &&
        latitude <= 90 &&
        longitude >= -180 &&
        longitude <= 180 &&
        !(latitude == 0 && longitude == 0);
  }

  void _fitMapToShops() {
    if (!_mapReady) return;
    final locations = _shops
        .where(_hasMapLocation)
        .map((shop) => LatLng(shop.latitude!, shop.longitude!))
        .toList();
    if (locations.isEmpty) return;

    _mapController.fitCamera(
      CameraFit.coordinates(
        coordinates: locations,
        padding: const EdgeInsets.fromLTRB(48, 190, 48, 170),
        maxZoom: 13,
      ),
    );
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
      if (_mapReady && showLoading) _fitMapToShops();
    } catch (e) {
      if (!mounted) return;
      if (showLoading) setState(() => _isLoading = false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).commonOperationFailed),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      });
    }
  }

  Future<void> _loadOffers() async {
    if (mounted) {
      setState(() {
        _isLoadingOffers = true;
        _offersError = null;
      });
    }
    try {
      final offers = await _offerService.getActiveOffers(limit: 50);
      if (!mounted) return;
      setState(() {
        _offers = offers;
        _isLoadingOffers = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _offersError = error.toString().replaceFirst('Exception: ', '');
        _isLoadingOffers = false;
      });
    }
  }

  void _onOfferTap(OfferModel offer) {
    final matchingShops = _shops.where((shop) => shop.id == offer.shopId);
    if (matchingShops.isNotEmpty) _onShopTap(matchingShops.first);
  }

  Widget _buildOffersTab() {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _loadOffers,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          children: [
            SectionHeader(title: AppLocalizations.of(context).offerActive),
            const SizedBox(height: 12),
            if (_isLoadingOffers)
              const SizedBox(height: 240, child: LoadingView())
            else if (_offersError != null)
              EmptyStateCard(
                title: AppLocalizations.of(context).offerLoadFailed,
                subtitle: AppLocalizations.of(context).commonOperationFailed,
                actionLabel: AppLocalizations.of(context).offerTryAgain,
                onAction: _loadOffers,
              )
            else if (_offers.isEmpty)
              EmptyStateCard(
                title: AppLocalizations.of(context).offerNoneActive,
                subtitle: AppLocalizations.of(context).offerCheckBack,
              )
            else
              ..._offers.map(
                (offer) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OfferCard(
                    offer: offer,
                    shopId: offer.shopId,
                    vendorId: offer.vendorId,
                    onTap: () => _onOfferTap(offer),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _onMarkerTap(ShopModel shop) {
    setState(() => _selectedShopId = shop.id);
  }

  void _onShopTap(ShopModel shop) {
    setState(() => _selectedShopId = null);
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => ShopDetailScreen(shop: shop)));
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
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final selectedShop = _selectedShopId != null
        ? _shops.firstWhere((s) => s.id == _selectedShopId)
        : null;

    if (_selectedNavIndex == 1) {
      return Scaffold(
        body: ShopListScreen(
          shops: _filteredShops,
          userPosition: _userPosition,
          initialCategory: _selectedCategory,
          customerProfile: _profile,
          showEnquireButton: true,
        ),
        bottomNavigationBar: _buildNavigationBar(colorScheme),
      );
    }
    if (_selectedNavIndex == 2) {
      return Scaffold(
        body: _buildOffersTab(),
        bottomNavigationBar: _buildNavigationBar(colorScheme),
      );
    }
    if (_selectedNavIndex == 3) {
      return Scaffold(
        body: const CustomerEnquiriesScreen(),
        bottomNavigationBar: _buildNavigationBar(colorScheme),
      );
    }
    if (_selectedNavIndex == 4) {
      return Scaffold(
        body: SafeArea(child: ProfileTab(profile: _profile)),
        bottomNavigationBar: _buildNavigationBar(colorScheme),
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
                  if (_shops.any(_hasMapLocation)) {
                    _fitMapToShops();
                  } else if (_userPosition != null) {
                    _animateToUserLocation();
                  }
                  if (mounted) setState(() {});
                },
                onTap: (_, __) => setState(() => _selectedShopId = null),
              ),
              children: [
                openStreetMapTileLayer(isDark: isDark),
                MarkerLayer(
                  markers: [
                    for (final shop in _filteredShops)
                      if (_hasMapLocation(shop))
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
          if (_shops.any(_hasMapLocation))
            Positioned(
              right: 16,
              bottom: 16,
              child: FloatingActionButton.small(
                heroTag: 'fit-all-shop-locations',
                tooltip: l10n.customerShowAllLocations,
                onPressed: _fitMapToShops,
                child: const Icon(Icons.zoom_out_map_rounded),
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
                        'Shopspot',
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
                        tooltip: l10n.mapRefresh,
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
                        tooltip: l10n.navHelp,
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
                if (_filteredShops.any((shop) => !_hasMapLocation(shop)))
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
                    child: Text(
                      l10n.mapSomeMissingLocations,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontFamily: 'InstrumentSans',
                      ),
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
                              l10n.mapLocationPrompt,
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
                        l10n.mapLoadingNotice,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontFamily: 'InstrumentSans',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                if (selectedShop != null) _buildShopCard(selectedShop),
                if (!_filteredShops.any(_hasMapLocation) &&
                    !_isLoading &&
                    selectedShop == null)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        _filteredShops.isNotEmpty
                            ? l10n.mapMissingCoordinates
                            : _shops.isEmpty
                            ? l10n.mapNoListings
                            : l10n.mapNoMatches,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontFamily: 'InstrumentSans',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                if (_isLoading)
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: LoadingView(message: l10n.commonLoading),
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildNavigationBar(colorScheme),
    );
  }

  Widget _buildNavigationBar(ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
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
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.map_outlined, size: 22),
                activeIcon: Icon(Icons.map, size: 22),
                label: l10n.navMap,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list_outlined, size: 22),
                activeIcon: Icon(Icons.list, size: 22),
                label: l10n.listTab,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_offer_outlined, size: 22),
                activeIcon: Icon(Icons.local_offer, size: 22),
                label: l10n.vendorOffers,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline, size: 22),
                activeIcon: Icon(Icons.chat_bubble, size: 22),
                label: l10n.navEnquiries,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded, size: 22),
                activeIcon: Icon(Icons.person_rounded, size: 22),
                label: l10n.navProfile,
              ),
            ],
          ),
        ),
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
                        AppLocalizations.of(context).mapClose,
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
                  '${shop.category} · ${AppLocalizations.of(context).mapHoursUnknown} · ${distanceKm != null ? AppFormatters.formatDistance(distanceKm) : AppLocalizations.of(context).mapDistanceUnknown}',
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
                      : AppLocalizations.of(context).mapAddressMissing,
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
                        child: Text(AppLocalizations.of(context).mapCall),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) {
                            final session = context.read<SessionController>();
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.of(context)
                                    .viewInsets
                                    .bottom,
                                left: 20,
                                right: 20,
                                top: 20,
                              ),
                              child: EnquirySheet(
                                shopId: shop.id,
                                vendorId: shop.ownerId,
                                customerId: session.userId ?? '',
                                productId: null,
                                shopName: shop.shopName,
                              ),
                            );
                          },
                        ),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(AppLocalizations.of(context).mapEnquire),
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
