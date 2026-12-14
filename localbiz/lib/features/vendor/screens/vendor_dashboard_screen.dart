import 'package:flutter/material.dart';
import '../../../core/services/supabase_client.dart';
import '../../../features/analytics/screens/analytics_screen.dart';
import '../../../features/vendor/screens/create_edit_shop_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../features/products/screens/vendor_products_screen.dart';
import '../../../features/offers/screens/vendor_offers_screen.dart';
import '../../../features/enquiries/screens/vendor_enquiries_screen.dart';
import '../../../features/support/support_screen.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/vendor_stat_card.dart';
import '../../../widgets/theme_switch.dart';
import '../../../shared/widgets/profile_tab.dart';

class VendorDashboardScreen extends StatefulWidget {
  const VendorDashboardScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<VendorDashboardScreen> createState() => _VendorDashboardScreenState();
}

class _VendorDashboardScreenState extends State<VendorDashboardScreen> {
  int _tabIndex = 0;
  int _catalogueSubIndex = 0;
  bool _isLoading = true;
  ShopModel? _shop;
  int _shopViews = 0;
  int _productViews = 0;
  int _enquiries = 0;
  int _offerClicks = 0;

  final ShopService _shopService = ShopService();

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
      _pages = [
      _buildDashboardTabPlaceholder(),
      _buildCatalogueTab(),
      const VendorEnquiriesScreen(),
      const AnalyticsScreen(),
      ProfileTab(profile: widget.profile),
    ];
    _loadVendorOverview();
  }

  Widget _buildDashboardTabPlaceholder() {
    return const SizedBox.shrink();
  }

  Widget _buildCatalogueTab() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          SegmentedButton<int>(
            segments: const [
              ButtonSegment<int>(
                value: 0,
                label: Text('Products'),
                icon: Icon(Icons.inventory_2_outlined),
              ),
              ButtonSegment<int>(
                value: 1,
                label: Text('Offers'),
                icon: Icon(Icons.local_offer_outlined),
              ),
            ],
            selected: {_catalogueSubIndex},
            onSelectionChanged: (set) => setState(() => _catalogueSubIndex = set.first),
            multiSelectionEnabled: false,
          ),
          Expanded(
            child: IndexedStack(
              index: _catalogueSubIndex,
              children: [
                VendorProductsScreen(profile: widget.profile),
                VendorOffersScreen(profile: widget.profile),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _loadVendorOverview() async {
    setState(() => _isLoading = true);
    try {
      final shop = await _shopService.getMyShop(widget.profile.id);
      int shopViews = 0;
      int productViews = 0;
      int offerClicks = 0;

      if (shop != null) {
        final productRows =
            await supabase.from('products').select('id').eq('shop_id', shop.id);
        final offerRows =
            await supabase.from('offers').select('id').eq('shop_id', shop.id);
        final interactionRows = await supabase
            .from('interactions')
            .select('event_type')
            .eq('shop_id', shop.id);

        for (final row in interactionRows as List) {
          final eventType = row['event_type'] as String;
          switch (eventType) {
            case 'shop_view':
              shopViews++;
              break;
            case 'product_view':
              productViews++;
              break;
            case 'offer_click':
              offerClicks++;
              break;
          }
        }
      }

      final enquiryRows = await supabase
          .from('enquiries')
          .select('id')
          .eq('vendor_id', widget.profile.id);

      if (!mounted) return;
      setState(() {
        _shop = shop;
        _shopViews = shopViews;
        _productViews = productViews;
        _enquiries = (enquiryRows as List).length;
        _offerClicks = offerClicks;
        _isLoading = false;
        _pages[0] = _buildDashboardTab(
          widget.profile.fullName.trim().split(' ').first.isNotEmpty
              ? widget.profile.fullName.trim().split(' ').first
              : 'Vendor',
        );
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _navigateToCreateEditShop() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CreateEditShopScreen(profile: widget.profile, shop: _shop),
      ),
    );
    if (result == true) {
      _loadVendorOverview();
    }
  }

  @override
  Widget build(BuildContext context) {
    final firstName = widget.profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : 'Vendor';

    _pages[0] = _buildDashboardTab(displayName);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your shop',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SupportScreen()),
            ),
            tooltip: 'Help',
          ),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 160),
            child: const ThemeSwitch(),
          ),
        ],
      ),
      body: IndexedStack(index: _tabIndex, children: _pages),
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
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'Shop',
            ),
            NavigationDestination(
              icon: Icon(Icons.category_outlined),
              selectedIcon: Icon(Icons.category_rounded),
              label: 'Catalogue',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded),
              label: 'Enquiries',
            ),
            NavigationDestination(
              icon: Icon(Icons.analytics_outlined),
              selectedIcon: Icon(Icons.analytics_rounded),
              label: 'Analytics',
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

  Widget _buildDashboardTab(String displayName) {
    final conversionRate = _shopViews > 0 ? (_enquiries / _shopViews * 100) : null;

    return RefreshIndicator(
      onRefresh: _loadVendorOverview,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 80),
        children: [
          Text(
            'Welcome, $displayName',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontFamily: 'Fraunces',
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Manage your shop, products, offers, and customer enquiries.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontFamily: 'InstrumentSans',
                ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Shop summary'),
          const SizedBox(height: 10),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_shop == null)
            EmptyStateCard(
              title: 'No shop profile yet',
              subtitle: 'Set up your storefront details to start listing products.',
              actionLabel: 'Create your shop',
              onAction: _navigateToCreateEditShop,
            )
          else
            Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Theme.of(context).colorScheme.outline, width: 0.5),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _shop!.shopName,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontFamily: 'Fraunces',
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).colorScheme.onSurface,
                                  ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _shop!.category,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                    fontFamily: 'InstrumentSans',
                                  ),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: _navigateToCreateEditShop,
                        child: const Text('Edit'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() => _tabIndex = 1);
                  },
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add product'),
                ),
              ],
            ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Performance'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: [
              VendorStatCard(
                label: 'Shop views',
                value: '$_shopViews',
              ),
              VendorStatCard(
                label: 'Product views',
                value: '$_productViews',
              ),
              VendorStatCard(
                label: 'Enquiries',
                value: '$_enquiries',
              ),
              VendorStatCard(
                label: 'Offer clicks',
                value: '$_offerClicks',
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Theme.of(context).colorScheme.outline, width: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Enquiry rate',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontFamily: 'InstrumentSans',
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  conversionRate != null
                      ? '${conversionRate.toStringAsFixed(1)}% of shop views'
                      : 'No views yet',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontFamily: 'Fraunces',
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 22,
                      ),
                ),
                if (conversionRate != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    '$_enquiries enquiries / $_shopViews shop views',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontFamily: 'InstrumentSans',
                        ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Recent activity'),
          const SizedBox(height: 10),
          EmptyStateCard(
            title: 'No recent activity',
            subtitle: 'Activity will appear here as customers interact with your shop.',
          ),
        ],
      ),
    );
  }
}
