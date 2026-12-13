import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../features/customer/screens/map_screen.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../features/shops/screens/shop_list_screen.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../enquiries/screens/customer_enquiries_screen.dart';
import '../../auth/services/auth_provider.dart';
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
    final pages = [
      MapScreen(profile: widget.profile),
      ShopListScreen(shops: [], userPosition: null),
      const CustomerEnquiriesScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('LocalBiz'),
        actions: const [ThemeSwitch()],
      ),
      body: IndexedStack(index: _tabIndex, children: pages),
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
}