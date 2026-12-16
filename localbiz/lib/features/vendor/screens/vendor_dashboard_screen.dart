import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/session/session_controller.dart';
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
import '../../../widgets/theme_switch.dart';
import '../../../shared/widgets/profile_tab.dart';

class VendorDashboardScreen extends StatefulWidget {
  const VendorDashboardScreen({super.key});

  @override
  State<VendorDashboardScreen> createState() => _VendorDashboardScreenState();
}

class _VendorDashboardScreenState extends State<VendorDashboardScreen> {
  int _tabIndex = 0;
  int _catalogueSubIndex = 0;
  bool _isLoading = true;
  ShopModel? _shop;

  final ShopService _shopService = ShopService();

  late final List<Widget> _pages;

  UserProfile get _profile => context.read<SessionController>().profile!;

  @override
  void initState() {
    super.initState();
    _pages = [
      _buildDashboardTabPlaceholder(),
      _buildCatalogueTab(),
      const VendorEnquiriesScreen(),
      ProfileTab(profile: _profile),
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
            onSelectionChanged: (set) =>
                setState(() => _catalogueSubIndex = set.first),
            multiSelectionEnabled: false,
          ),
          Expanded(
            child: IndexedStack(
              index: _catalogueSubIndex,
              children: [
                const VendorProductsScreen(),
                const VendorOffersScreen(),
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
      final shop = await _shopService.getMyShop(_profile.id);

      if (!mounted) return;
      setState(() {
        _shop = shop;
        _isLoading = false;
        _pages[0] = _buildDashboardTab(
          _profile.fullName.trim().split(' ').first.isNotEmpty
              ? _profile.fullName.trim().split(' ').first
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
        builder: (_) =>
            CreateEditShopScreen(shop: _shop),
      ),
    );
    if (result == true) {
      await _loadVendorOverview();
    }
  }

  @override
  Widget build(BuildContext context) {
    final firstName = _profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : 'Vendor';

    _pages[0] = _buildDashboardTab(displayName);
    _pages[3] = ProfileTab(profile: _profile);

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
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const SupportScreen())),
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
              subtitle:
                  'Set up your storefront details to start listing products.',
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
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: _shop!.imageUrl == null
                            ? Container(
                                width: 76,
                                height: 76,
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                                child: Icon(
                                  Icons.storefront_outlined,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                              )
                            : Image.network(
                                _shop!.imageUrl!,
                                width: 76,
                                height: 76,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  width: 76,
                                  height: 76,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest,
                                  child: Icon(
                                    Icons.storefront_outlined,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _shop!.shopName,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontFamily: 'Fraunces',
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface,
                                  ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _shop!.category,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                    fontFamily: 'InstrumentSans',
                                  ),
                            ),
                            if (_shop!.address.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                _shop!.address,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                              ),
                            ],
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(
                                  _shop!.latitude != null &&
                                          _shop!.longitude != null
                                      ? Icons.location_on
                                      : Icons.location_off_outlined,
                                  size: 15,
                                  color:
                                      _shop!.latitude != null &&
                                          _shop!.longitude != null
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _shop!.latitude != null &&
                                          _shop!.longitude != null
                                      ? 'Location appears on customer map'
                                      : 'Add a map pin to appear on customer map',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton.icon(
                    onPressed: _navigateToCreateEditShop,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit shop'),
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
          if (_shop != null) const AnalyticsScreen(embedded: true),
        ],
      ),
    );
  }
}
