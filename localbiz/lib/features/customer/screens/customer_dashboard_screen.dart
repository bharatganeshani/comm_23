import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../core/session/session_controller.dart';
import '../../../features/customer/widgets/category_chips.dart';
import '../../../features/customer/widgets/customer_search_bar.dart';
import '../../../features/chatbot/screens/chat_screen.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../features/shops/screens/shop_list_screen.dart';
import '../../../features/shops/screens/search_screen.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/offer_card.dart';
import '../../../shared/widgets/product_card.dart';
import '../../../shared/widgets/profile_tab.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/shop_card.dart';
import '../../enquiries/screens/customer_enquiries_screen.dart';
import '../../../l10n/app_localizations.dart';

class CustomerDashboardScreen extends StatefulWidget {
  const CustomerDashboardScreen({super.key});

  @override
  State<CustomerDashboardScreen> createState() =>
      _CustomerDashboardScreenState();
}

class _CustomerDashboardScreenState extends State<CustomerDashboardScreen> {
  int _tabIndex = 0;
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _searchQuery = '';

  bool _isLoading = true;
  List<ShopModel> _shops = [];
  List<ProductModel> _products = [];
  List<OfferModel> _offers = [];
  Position? _userPosition;
  bool _locationPermissionDenied = false;

  UserProfile get _profile => context.read<SessionController>().profile!;

  static const List<String> _categories = [
    'All',
    'Stationery',
    'Clothing',
    'Footwear',
    'Electronics',
    'Grocery',
    'Food',
    'Pharmacy',
    'Salon',
    'Other',
  ];

  final ShopService _shopService = ShopService();
  final ProductService _productService = ProductService();
  final OfferService _offerService = OfferService();

  @override
  void initState() {
    super.initState();
    _loadHomeData();
    _requestLocationPermission();
  }

  @override
  void dispose() {
    _searchController.dispose();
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

  Future<void> _loadHomeData() async {
    setState(() => _isLoading = true);
    try {
      final shopsFuture = _shopService.getAllShops();
      final productsFuture = _productService.getLatestProducts(limit: 10);
      final offersFuture = _offerService.getActiveOffers(limit: 10);

      final results = await Future.wait([
        shopsFuture,
        productsFuture,
        offersFuture,
      ]);

      if (!mounted) return;
      setState(() {
        _shops = results[0] as List<ShopModel>;
        _products = results[1] as List<ProductModel>;
        _offers = results[2] as List<OfferModel>;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).commonOperationFailed),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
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

  void _onShopTap(ShopModel shop) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ShopDetailScreen(shop: shop),
      ),
    );
  }

  void _onProductTap(ProductModel product) {
    final session = context.read<SessionController>();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          product: product,
          customerId: session.userId ?? '',
          vendorId: product.vendorId,
          shopName: product.shopName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final firstName = _profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : l10n.authCustomer;

    final pages = [
      _buildHomeTab(displayName),
      const SearchScreen(),
      const CustomerEnquiriesScreen(),
      ProfileTab(profile: _profile),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.storefront_rounded,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text('Shopspot'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.smart_toy_outlined,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const ChatScreen())),
            tooltip: l10n.supportAskJoe,
          ),
        ],
      ),
      body: IndexedStack(index: _tabIndex, children: pages),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const ChatScreen())),
        tooltip: l10n.supportAskJoe,
        child: Icon(
          Icons.smart_toy_rounded,
          color: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _tabIndex,
          onDestinationSelected: (index) => setState(() => _tabIndex = index),
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search_rounded),
              label: l10n.navSearch,
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded),
              label: l10n.navEnquiries,
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: l10n.navProfile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab(String displayName) {
    final l10n = AppLocalizations.of(context);
    final filteredShops = _filteredShops;

    return RefreshIndicator(
      onRefresh: _loadHomeData,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Text(
            l10n.customerGreeting(displayName),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w600,
              color: Theme.of(context).textTheme.headlineMedium?.color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.customerIntro,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
              fontFamily: 'InstrumentSans',
            ),
          ),
          const SizedBox(height: 18),
          CustomerSearchBar(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
          ),
          const SizedBox(height: 16),
          CategoryChips(
            categories: _categories,
            selectedCategory: _selectedCategory,
            onSelected: (cat) => setState(() => _selectedCategory = cat),
          ),
          const SizedBox(height: 24),
          if (_locationPermissionDenied)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.location_off,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.customerLocationDenied,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (_locationPermissionDenied) const SizedBox(height: 16),
          SectionHeader(
            title: l10n.customerNearbyShops,
            actionLabel: l10n.customerExplore,
            onActionTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ShopListScreen(
                    shops: _shops,
                    userPosition: _userPosition,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (filteredShops.isEmpty)
            EmptyStateCard(
              title: l10n.customerNoNearbyShops,
              subtitle:
                  l10n.customerNoNearbyHelp,
            )
          else
            SizedBox(
              height: 136,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filteredShops.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) {
                  final shop = filteredShops[i];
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
                  return ShopCard(
                    shop: shop,
                    distanceKm: distanceKm,
                    onTap: () => _onShopTap(shop),
                  );
                },
              ),
            ),
          const SizedBox(height: 24),
          SectionHeader(title: l10n.customerLatestProducts),
          const SizedBox(height: 12),
          if (_isLoading)
            const SizedBox.shrink()
          else if (_products.isEmpty)
            EmptyStateCard(
              title: l10n.customerNoProducts,
              subtitle: l10n.customerLatestProductsHelp,
            )
          else
            SizedBox(
              height: 174,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _products.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) => ProductCard(
                  product: _products[i],
                  onTap: () => _onProductTap(_products[i]),
                ),
              ),
            ),
          const SizedBox(height: 24),
          SectionHeader(
            title: l10n.customerActiveOffers,
            actionLabel: l10n.customerViewAll,
            onActionTap: () => setState(() => _tabIndex = 1),
          ),
          const SizedBox(height: 12),
          if (_isLoading)
            const SizedBox.shrink()
          else if (_offers.isEmpty)
            EmptyStateCard(
              title: l10n.customerNoActiveOffers,
              subtitle: l10n.customerOffersHelp,
            )
          else
            ..._offers.map(
              (offer) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OfferCard(
                  offer: offer,
                  shopId: offer.shopId,
                  vendorId: offer.vendorId,
                ),
              ),
            ),
        ],
      ),
    );
  }

}
