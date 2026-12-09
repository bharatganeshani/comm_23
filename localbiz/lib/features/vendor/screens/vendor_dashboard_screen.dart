import 'package:material_ui/material_ui.dart';
import '../../../core/services/supabase_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/profile_tab.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/vendor_action_tile.dart';
import '../widgets/vendor_stat_card.dart';

class VendorDashboardScreen extends StatefulWidget {
  const VendorDashboardScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<VendorDashboardScreen> createState() => _VendorDashboardScreenState();
}

class _VendorDashboardScreenState extends State<VendorDashboardScreen> {
  int _tabIndex = 0;
  bool _isLoading = true;
  ShopModel? _shop;
  int _productCount = 0;
  int _offerCount = 0;
  int _enquiryCount = 0;
  int _interactionCount = 0;

  @override
  void initState() {
    super.initState();
    _loadVendorOverview();
  }

  Future<void> _loadVendorOverview() async {
    setState(() => _isLoading = true);
    try {
      final shopRow = await supabase
          .from('shops')
          .select()
          .eq('owner_id', widget.profile.id)
          .limit(1)
          .maybeSingle();

      final shop = shopRow != null ? ShopModel.fromMap(shopRow) : null;
      int products = 0;
      int offers = 0;
      int interactions = 0;

      if (shop != null) {
        final productRows =
            await supabase.from('products').select('id').eq('shop_id', shop.id);
        final offerRows =
            await supabase.from('offers').select('id').eq('shop_id', shop.id);
        final interactionRows = await supabase
            .from('interactions')
            .select('id')
            .eq('shop_id', shop.id);

        products = (productRows as List).length;
        offers = (offerRows as List).length;
        interactions = (interactionRows as List).length;
      }

      final enquiryRows = await supabase
          .from('enquiries')
          .select('id')
          .eq('vendor_id', widget.profile.id);

      if (!mounted) return;
      setState(() {
        _shop = shop;
        _productCount = products;
        _offerCount = offers;
        _interactionCount = interactions;
        _enquiryCount = (enquiryRows as List).length;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  void _showPhaseNotice(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature will be implemented in the next phase.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firstName = widget.profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : 'Vendor';

    final pages = [
      _buildDashboardTab(displayName),
      _buildModulePlaceholder(
        icon: Icons.inventory_2_outlined,
        title: 'Products',
        subtitle: 'Product management will be added in the next phase.',
      ),
      _buildModulePlaceholder(
        icon: Icons.local_offer_outlined,
        title: 'Offers',
        subtitle: 'Offer creation & management will be added in the next phase.',
      ),
      _buildModulePlaceholder(
        icon: Icons.insights_outlined,
        title: 'Analytics',
        subtitle: 'Detailed shop analytics will be added in the next phase.',
      ),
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
                Icons.store_rounded,
                size: 18,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text('LocalBiz Vendor'),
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
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2_rounded),
              label: 'Products',
            ),
            NavigationDestination(
              icon: Icon(Icons.local_offer_outlined),
              selectedIcon: Icon(Icons.local_offer_rounded),
              label: 'Offers',
            ),
            NavigationDestination(
              icon: Icon(Icons.insights_outlined),
              selectedIcon: Icon(Icons.insights_rounded),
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
    return RefreshIndicator(
      onRefresh: _loadVendorOverview,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Text(
            'Welcome, $displayName',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Manage your shop, products, offers, and customer enquiries.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Shop management'),
          const SizedBox(height: 10),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_shop == null)
            EmptyStateCard(
              icon: Icons.storefront_outlined,
              title: 'No shop profile yet',
              subtitle: 'Set up your storefront details to start listing products.',
              action: AppButton(
                label: 'Set up shop',
                onPressed: () => _showPhaseNotice('Shop setup'),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.storefront_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _shop!.shopName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _shop!.category,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 14),
          AppButton(
            label: 'Add product',
            icon: Icons.add_rounded,
            onPressed: () => _showPhaseNotice('Add product'),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Quick actions'),
          const SizedBox(height: 10),
          VendorActionTile(
            icon: Icons.inventory_2_outlined,
            title: 'Manage products',
            subtitle: '$_productCount products listed',
            onTap: () => setState(() => _tabIndex = 1),
          ),
          const SizedBox(height: 10),
          VendorActionTile(
            icon: Icons.local_offer_outlined,
            title: 'Manage offers',
            subtitle: '$_offerCount active promotions',
            onTap: () => setState(() => _tabIndex = 2),
          ),
          const SizedBox(height: 22),
          SectionHeader(
            title: 'Analytics overview',
            actionLabel: 'Details',
            onActionTap: () => setState(() => _tabIndex = 3),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              VendorStatCard(
                label: 'Interactions',
                value: '$_interactionCount',
                icon: Icons.visibility_outlined,
              ),
              VendorStatCard(
                label: 'Enquiries',
                value: '$_enquiryCount',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Customer enquiries'),
          const SizedBox(height: 10),
          EmptyStateCard(
            icon: Icons.inbox_outlined,
            title: _enquiryCount == 0
                ? 'No customer enquiries yet'
                : '$_enquiryCount customer enquiries',
            subtitle: 'Customer messages about your shop and products appear here.',
          ),
        ],
      ),
    );
  }

  Widget _buildModulePlaceholder({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: EmptyStateCard(
          icon: icon,
          title: title,
          subtitle: subtitle,
        ),
      ),
    );
  }
}
