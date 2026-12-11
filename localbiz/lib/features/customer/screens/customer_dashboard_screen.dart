import 'package:material_ui/material_ui.dart';

import '../../../core/services/supabase_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/profile_tab.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/category_chips.dart';
import '../widgets/customer_search_bar.dart';
import '../widgets/offer_card.dart';
import '../widgets/product_card.dart';
import '../widgets/shop_card.dart';

class CustomerDashboardScreen extends StatefulWidget {
  const CustomerDashboardScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<CustomerDashboardScreen> createState() =>
      _CustomerDashboardScreenState();
}

class _CustomerDashboardScreenState extends State<CustomerDashboardScreen> {
  static const List<String> _categories = [
    'All',
    'Groceries',
    'Electronics',
    'Fashion',
    'Bakery',
    'Services',
    'Pharmacy',
  ];

  final _searchController = TextEditingController();
  int _tabIndex = 0;
  String _selectedCategory = 'All';
  String _searchQuery = '';

  bool _isLoading = true;
  List<ShopModel> _shops = [];
  List<ProductModel> _products = [];
  List<OfferModel> _offers = [];

  @override
  void initState() {
    super.initState();
    _loadHomeData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadHomeData() async {
    setState(() => _isLoading = true);
    try {
      final shopsFuture = supabase
          .from('shops')
          .select()
          .eq('is_active', true)
          .order('created_at', ascending: false)
          .limit(10);

      final productsFuture = supabase
          .from('products')
          .select()
          .eq('is_available', true)
          .order('created_at', ascending: false)
          .limit(10);

      final offersFuture = supabase
          .from('offers')
          .select()
          .gte('valid_until', DateTime.now().toUtc().toIso8601String())
          .order('created_at', ascending: false)
          .limit(10);

      final results = await Future.wait([
        shopsFuture,
        productsFuture,
        offersFuture,
      ]);

      if (!mounted) return;
      setState(() {
        _shops = (results[0] as List)
            .map((e) => ShopModel.fromMap(e as Map<String, dynamic>))
            .toList();
        _products = (results[1] as List)
            .map((e) => ProductModel.fromMap(e as Map<String, dynamic>))
            .toList();
        _offers = (results[2] as List)
            .map((e) => OfferModel.fromMap(e as Map<String, dynamic>))
            .toList();
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  List<ShopModel> get _filteredShops {
    return _shops.where((shop) {
      final matchesCategory =
          _selectedCategory == 'All' ||
          shop.category.toLowerCase() == _selectedCategory.toLowerCase();
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          shop.shopName.toLowerCase().contains(q) ||
          shop.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final firstName = widget.profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : 'there';

    final pages = [
      _buildHomeTab(displayName),
      _buildExploreTab(),
      _buildOffersTab(),
      ProfileTab(profile: widget.profile),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.storefront_rounded,
                size: 18,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text('LocalBiz'),
          ],
        ),
      ),
      body: IndexedStack(index: _tabIndex, children: pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          selectedIndex: _tabIndex,
          onDestinationSelected: (index) => setState(() => _tabIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.local_offer_outlined),
              selectedIcon: Icon(Icons.local_offer_rounded),
              label: 'Offers',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab(String displayName) {
    final filteredShops = _filteredShops;

    return RefreshIndicator(
      onRefresh: _loadHomeData,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Text(
            'Hello, $displayName',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Discover trusted shops, products, and offers near you.',
            style: Theme.of(context).textTheme.bodyMedium,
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
          SectionHeader(
            title: 'Nearby shops',
            actionLabel: 'Explore',
            onActionTap: () => setState(() => _tabIndex = 1),
          ),
          const SizedBox(height: 12),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (filteredShops.isEmpty)
            const EmptyStateCard(
              icon: Icons.store_mall_directory_outlined,
              title: 'No nearby shops yet',
              subtitle:
                  'Local shops will appear here as vendors join LocalBiz.',
            )
          else
            SizedBox(
              height: 136,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filteredShops.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) => ShopCard(shop: filteredShops[i]),
              ),
            ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Popular products'),
          const SizedBox(height: 12),
          if (_isLoading)
            const SizedBox.shrink()
          else if (_products.isEmpty)
            const EmptyStateCard(
              icon: Icons.shopping_bag_outlined,
              title: 'No products listed yet',
              subtitle: 'Popular items from local stores will appear here.',
            )
          else
            SizedBox(
              height: 174,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _products.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) => ProductCard(product: _products[i]),
              ),
            ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Latest offers',
            actionLabel: 'View all',
            onActionTap: () => setState(() => _tabIndex = 2),
          ),
          const SizedBox(height: 12),
          if (_isLoading)
            const SizedBox.shrink()
          else if (_offers.isEmpty)
            const EmptyStateCard(
              icon: Icons.local_offer_outlined,
              title: 'No active offers right now',
              subtitle: 'Check back soon for deals from nearby shops.',
            )
          else
            ..._offers.map(
              (offer) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OfferCard(offer: offer),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildExploreTab() {
    final shops = _filteredShops;
    return RefreshIndicator(
      onRefresh: _loadHomeData,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Explore shops', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          CategoryChips(
            categories: _categories,
            selectedCategory: _selectedCategory,
            onSelected: (cat) => setState(() => _selectedCategory = cat),
          ),
          const SizedBox(height: 16),
          if (shops.isEmpty)
            const EmptyStateCard(
              icon: Icons.explore_outlined,
              title: 'No shops match this filter',
              subtitle: 'Try another category or pull down to refresh.',
            )
          else
            ...shops.map(
              (shop) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(height: 120, child: ShopCard(shop: shop)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOffersTab() {
    return RefreshIndicator(
      onRefresh: _loadHomeData,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Latest offers', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          if (_offers.isEmpty)
            const EmptyStateCard(
              icon: Icons.local_offer_outlined,
              title: 'No offers available yet',
              subtitle: 'Vendor promotions will appear here once published.',
            )
          else
            ..._offers.map(
              (offer) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OfferCard(offer: offer),
              ),
            ),
        ],
      ),
    );
  }
}
