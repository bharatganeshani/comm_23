import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/customer/widgets/customer_search_bar.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/shop_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  int _tabIndex = 0;
  String _query = '';

  bool _isLoading = false;
  List<ShopModel> _shops = [];
  List<ProductModel> _products = [];

  final ShopService _shopService = ShopService();
  final ProductService _productService = ProductService();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final q = _searchController.text.trim();
    if (q.isEmpty) {
      setState(() {
        _shops = [];
        _products = [];
        _query = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _query = q;
    });

    try {
      final shopsFuture = _shopService.searchShops(q);
      final productsFuture = _productService.searchProducts(q);

      final results = await Future.wait([shopsFuture, productsFuture]);

      if (!mounted) return;
      setState(() {
        _shops = results[0] as List<ShopModel>;
        _products = results[1] as List<ProductModel>;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Search failed: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          CustomerSearchBar(
            controller: _searchController,
            onChanged: (value) {},
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(
                      value: 0,
                      label: Text('Shops'),
                      icon: Icon(Icons.store_outlined),
                    ),
                    ButtonSegment(
                      value: 1,
                      label: Text('Products'),
                      icon: Icon(Icons.inventory_2_outlined),
                    ),
                  ],
                  selected: {_tabIndex},
                  onSelectionChanged: (set) {
                    setState(() => _tabIndex = set.first);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _isLoading
                ? const LoadingView()
                : _query.isEmpty
                ? const EmptyStateCard(
                    icon: Icons.search_outlined,
                    title: 'Search for shops or products',
                    subtitle: 'Type a name, category, or keyword to begin.',
                  )
                : _tabIndex == 0
                ? _buildShopsTab()
                : _buildProductsTab(),
          ),
        ],
      ),
    );
  }

  Widget _buildShopsTab() {
    if (_shops.isEmpty) {
      return const EmptyStateCard(
        icon: Icons.store_outlined,
        title: 'No shops found',
        subtitle: 'Try a different search term.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _shops.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final shop = _shops[i];
        return ShopCard(
          shop: shop,
          onTap: () {
            final authProvider = context.read<AuthProvider>();
            final profile = authProvider.profile;
            if (profile != null) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      ShopDetailScreen(shop: shop, customerId: profile.id),
                ),
              );
            }
          },
        );
      },
    );
  }

  Widget _buildProductsTab() {
    if (_products.isEmpty) {
      return const EmptyStateCard(
        icon: Icons.inventory_2_outlined,
        title: 'No products found',
        subtitle: 'Try a different search term.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _products.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final product = _products[i];
        return Card(
          child: ListTile(
            leading: product.imageUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.imageUrl!,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      cacheWidth: 56,
                      cacheHeight: 56,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.inventory_2),
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const SizedBox(
                          width: 56,
                          height: 56,
                          child: Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.inventory_2),
                  ),
            title: Text(product.productName),
            subtitle: Text(
              '${AppFormatters.formatPrice(product.price)} • ${product.category}',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              final authProvider = context.read<AuthProvider>();
              final profile = authProvider.profile;
              if (profile != null) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(
                      product: product,
                      customerId: profile.id,
                    ),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }
}
