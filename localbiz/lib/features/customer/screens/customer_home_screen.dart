import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../features/customer/screens/map_screen.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../features/shops/screens/shop_list_screen.dart';
import '../../../features/shops/screens/search_screen.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../features/shops/nearby_map_screen.dart';
import '../../../features/support/support_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../enquiries/screens/customer_enquiries_screen.dart';
import '../../../widgets/theme_switch.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final firstName = widget.profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : 'Customer';
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: cs.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.storefront_rounded,
                size: 18,
                color: cs.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text('LocalBiz'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.map_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NearbyMapScreen()),
            ),
            tooltip: 'Nearby Map',
          ),
            IconButton(
              icon: const Icon(Icons.help_outline_rounded),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SupportScreen()),
              ),
              tooltip: 'Help Assistant',
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 160),
              child: const ThemeSwitch(),
            ),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: [
          _buildHomeTab(displayName),
          ShopListScreen(shops: [], userPosition: null),
          const CustomerEnquiriesScreen(),
        ],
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
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.map_outlined),
              selectedIcon: Icon(Icons.map_rounded),
              label: 'Map',
            ),
            NavigationDestination(
              icon: Icon(Icons.list_outlined),
              selectedIcon: Icon(Icons.list_rounded),
              label: 'List',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded),
              label: 'Enquiries',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab(String displayName) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Text(
        'Hello, $displayName',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: cs.onSurface,
            ),
      ),
    );
  }
}