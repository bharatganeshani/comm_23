import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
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
import '../../../shared/widgets/product_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  int _tabIndex = 0;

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
      });
      return;
    }

    setState(() {
      _isLoading = true;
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
            content: Text(AppLocalizations.of(context).commonOperationFailed),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.commonSearch,
          style: tt.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomerSearchBar(
              controller: _searchController,
              onChanged: (v) => _searchController.text = v,
              onSubmitted: (_) => _search(),
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<int>(
            segments: [
              ButtonSegment<int>(value: 0, label: Text(l10n.listShops)),
              ButtonSegment<int>(value: 1, label: Text(l10n.listProducts)),
            ],
            selected: {_tabIndex},
            onSelectionChanged: (set) => setState(() => _tabIndex = set.first),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _isLoading
                ? LoadingView(message: l10n.listSearching)
                : _tabIndex == 0
                    ? _buildShopsList()
                    : _buildProductsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildShopsList() {
    if (_shops.isEmpty) {
      return EmptyStateCard(
        title: AppLocalizations.of(context).shopNoResults,
        subtitle: AppLocalizations.of(context).listTryDifferent,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _shops.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) => ShopCard(
        shop: _shops[i],
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ShopDetailScreen(
                shop: _shops[i],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductsList() {
    if (_products.isEmpty) {
      return EmptyStateCard(
        title: AppLocalizations.of(context).searchNoProducts,
        subtitle: AppLocalizations.of(context).listTryDifferent,
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _products.length,
      itemBuilder: (_, i) => ProductCard(
        product: _products[i],
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              product: _products[i],
              customerId: '',
              vendorId: _products[i].vendorId,
              shopName: _products[i].shopName,
            ),
          ),
        ),
      ),
    );
  }
}
