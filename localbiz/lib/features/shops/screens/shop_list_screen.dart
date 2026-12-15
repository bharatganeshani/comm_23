import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import '../../../features/customer/widgets/category_chips.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/shop_card.dart';
import '../../auth/services/auth_provider.dart';

class ShopListScreen extends StatefulWidget {
  const ShopListScreen({
    super.key,
    required this.shops,
    this.userPosition,
    this.initialCategory = 'All',
    this.customerProfile,
    this.showEnquireButton = false,
  });

  final List<ShopModel> shops;
  final Position? userPosition;
  final String initialCategory;
  final UserProfile? customerProfile;
  final bool showEnquireButton;

  @override
  State<ShopListScreen> createState() => _ShopListScreenState();
}

class _ShopListScreenState extends State<ShopListScreen> {
  static const List<String> _categories = [
    'All',
    'Stationery',
    'Footwear',
    'Food',
    'Grocery',
  ];

  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  List<ShopModel> get _filteredShops {
    var shops = widget.shops;
    if (_selectedCategory != 'All') {
      shops = shops
          .where((s) =>
              s.category.toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }
    return shops;
  }

  void _onShopTap(ShopModel shop) {
    final authProvider = context.read<AuthProvider>();
    final profile = authProvider.profile;
    if (profile != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ShopDetailScreen(
            shop: shop,
            customerId: profile.id,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final shops = _filteredShops;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Shops',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
        ),
      ),
      body: shops.isEmpty
          ? const EmptyStateCard(
              title: 'No shops found',
              subtitle: 'Try a different category or search term.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: shops.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final shop = shops[i];
                double? distanceKm;
                if (widget.userPosition != null &&
                    shop.latitude != null &&
                    shop.longitude != null) {
                  distanceKm = Geolocator.distanceBetween(
                    widget.userPosition!.latitude,
                    widget.userPosition!.longitude,
                    shop.latitude!,
                    shop.longitude!,
                  ) /
                      1000;
                }
                return ShopCard(
                  shop: shop,
                  distanceKm: distanceKm,
                  onTap: () => _onShopTap(shop),
                  customerProfile: widget.customerProfile,
                  showEnquireButton: widget.showEnquireButton,
                );
              },
            ),
    );
  }
}