import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../widgets/area_map.dart';
import '../../vendor/services/shop_service.dart';
import 'shop_detail_screen.dart';

class AreaMapScreen extends StatefulWidget {
  const AreaMapScreen({super.key});

  @override
  State<AreaMapScreen> createState() => _AreaMapScreenState();
}

class _AreaMapScreenState extends State<AreaMapScreen> {
  final ShopService _shopService = ShopService();

  bool _isLoading = true;
  List<ShopModel> _shops = [];
  LatLng _mapCenter = defaultAreaCenter;
  double _mapZoom = 13.0;
  bool _showDefaultNote = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final shops = await _shopService.getAllShops();
      if (!mounted) return;

      await _determineMapCenter();

      setState(() {
        _shops = shops;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Failed to load shops: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _determineMapCenter() async {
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
          setState(() {
            _mapCenter = LatLng(position.latitude, position.longitude);
            _mapZoom = 15.0;
            _showDefaultNote = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _mapCenter = defaultAreaCenter;
            _mapZoom = 13.0;
            _showDefaultNote = true;
          });
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _mapCenter = defaultAreaCenter;
          _mapZoom = 13.0;
          _showDefaultNote = true;
        });
      }
    }
  }

  void _onShopTap(ShopModel shop) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ShopDetailScreen(
          shop: shop,
          customerId: '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shopsWithCoords = _shops
        .where((s) => s.latitude != null && s.longitude != null)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Shops near you')),
      body: _isLoading
          ? const LoadingView()
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      _errorMessage!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.error,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : shopsWithCoords.isEmpty
                  ? const EmptyStateCard(
                      icon: Icons.map_outlined,
                      title: 'No shops have a map location yet.',
                      subtitle: 'Shops with coordinates will appear on the map.',
                    )
                  : Column(
                      children: [
                        if (_showDefaultNote)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            color: AppColors.warning.withValues(alpha: 0.1),
                            child: Text(
                              'Showing the default area. Allow location to centre the map on you.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.warning,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        Expanded(
                          child: AreaMap(
                            center: _mapCenter,
                            shops: _shops,
                            zoom: _mapZoom,
                            onShopTap: _onShopTap,
                          ),
                        ),
                      ],
                    ),
    );
  }
}