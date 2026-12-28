import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../core/session/session_controller.dart';
import '../../../features/shops/screens/shop_list_screen.dart';
import '../../../features/shops/nearby_map_screen.dart';
import '../../../features/support/support_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../enquiries/screens/customer_enquiries_screen.dart';
import '../../../widgets/theme_switch.dart';
import '../../../l10n/app_localizations.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  int _tabIndex = 0;
  List<ShopModel> _shops = [];
  Position? _userPosition;
  bool _isLoadingShops = true;
  String? _locationError;

  final ShopService _shopService = ShopService();

  @override
  void initState() {
    super.initState();
    _loadUserPositionAndShops();
  }

  UserProfile get _profile => context.read<SessionController>().profile!;

  Future<void> _loadUserPositionAndShops() async {
    setState(() {
      _isLoadingShops = true;
      _locationError = null;
    });

    try {
      // Request location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
        );

        if (!mounted) return;
        setState(() => _userPosition = position);

        // Load nearby shops
        await _loadNearbyShops(position);
      } else {
        // Fallback: load all shops without distance sorting
        await _loadAllShops();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _locationError = AppLocalizations.of(context).customerLocationUnavailable);
      await _loadAllShops();
    } finally {
      if (mounted) {
        setState(() => _isLoadingShops = false);
      }
    }
  }

  Future<void> _loadNearbyShops(Position position) async {
    try {
      final shops = await _shopService.getNearbyShops(
        userLat: position.latitude,
        userLng: position.longitude,
        maxDistanceKm: 50,
      );
      if (mounted) {
        setState(() => _shops = shops);
      }
    } catch (e) {
      if (mounted) {
        await _loadAllShops();
      }
    }
  }

  Future<void> _loadAllShops() async {
    try {
      final shops = await _shopService.getAllShops(onlyActive: true, limit: 50);
      if (mounted) {
        setState(() => _shops = shops);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _shops = []);
      }
    }
  }

  Future<void> _refreshShops() async {
    if (_userPosition != null) {
      await _loadNearbyShops(_userPosition!);
    } else {
      await _loadAllShops();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final firstName = _profile.fullName.trim().split(' ').first;
    final displayName = firstName.isNotEmpty ? firstName : l10n.authCustomer;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/app_icon.png',
                width: 32,
                height: 32,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            const Text('Shopspot'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.map_outlined),
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const NearbyMapScreen())),
            tooltip: l10n.locationNearbyMap,
          ),
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const SupportScreen())),
            tooltip: l10n.supportAskJoe,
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
          RefreshIndicator(
            onRefresh: _refreshShops,
            child: ShopListScreen(
              shops: _shops,
              userPosition: _userPosition,
              customerProfile: _profile,
              showEnquireButton: true,
            ),
          ),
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
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.map_outlined),
              selectedIcon: Icon(Icons.map_rounded),
              label: l10n.navMap,
            ),
            NavigationDestination(
              icon: Icon(Icons.list_outlined),
              selectedIcon: Icon(Icons.list_rounded),
              label: l10n.listTab,
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded),
              label: l10n.navEnquiries,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab(String displayName) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.customerGreeting(displayName),
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: cs.onSurface),
          ),
          const SizedBox(height: 16),
          if (_locationError != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                _locationError!,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: cs.error),
                textAlign: TextAlign.center,
              ),
            ),
          if (!_isLoadingShops && _shops.isEmpty)
            Text(
              l10n.customerNoNearbyFound,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: cs.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}
