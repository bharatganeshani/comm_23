import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/session/session_controller.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/theme/app_theme.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/products/screens/product_form_screen.dart';
import '../../../features/vendor/screens/create_edit_shop_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';

class VendorProductsScreen extends StatefulWidget {
  const VendorProductsScreen({super.key});

  @override
  State<VendorProductsScreen> createState() => _VendorProductsScreenState();
}

class _VendorProductsScreenState extends State<VendorProductsScreen> {
  final ProductService _productService = ProductService();
  final ShopService _shopService = ShopService();
  ShopModel? _shop;
  bool _isLoadingShop = true;
  int _productsRevision = 0;

  String get _vendorId => context.read<SessionController>().userId!;

  @override
  void initState() {
    super.initState();
    _loadShop();
  }

  Future<void> _loadShop() async {
    try {
      final shop = await _shopService.getMyShop(_vendorId);
      if (mounted) {
        setState(() {
          _shop = shop;
          _isLoadingShop = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingShop = false);
    }
  }

  Future<void> _navigateToAddProduct() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => ProductFormScreen(shopId: _shop!.id)),
    );
    if (result == true && mounted) _reloadProducts();
  }

  Future<void> _navigateToCreateEditShop() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            CreateEditShopScreen(shop: _shop),
      ),
    );
    if (result == true) {
      _loadShop();
    }
  }

  Future<void> _navigateToEditProduct(ProductModel product) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(shopId: _shop!.id, product: product),
      ),
    );
    if (result == true && mounted) _reloadProducts();
  }

  void _reloadProducts() {
    setState(() => _productsRevision++);
  }

  Future<void> _deleteProduct(ProductModel product) async {
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Delete product',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        content: Text(
          'Are you sure you want to delete ${product.productName}?',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
            fontFamily: 'InstrumentSans',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancel', style: TextStyle(color: cs.onSurfaceVariant)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: cs.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && _shop != null) {
      try {
        await _productService.deleteProduct(
          productId: product.id,
          shopId: _shop!.id,
        );
        if (mounted) _reloadProducts();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Product deleted'),
              backgroundColor: cs.primary,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete product: $e'),
              backgroundColor: cs.error,
            ),
          );
        }
      }
    }
  }

  Future<void> _toggleAvailability(
    ProductModel product,
    bool isAvailable,
  ) async {
    try {
      await _productService.setAvailability(
        productId: product.id,
        shopId: _shop!.id,
        isAvailable: isAvailable,
      );
      if (mounted) _reloadProducts();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isAvailable
                  ? '${product.productName} is now available'
                  : '${product.productName} is now unavailable',
            ),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update availability: $e'),
            backgroundColor: AppColors.error,
          ),
        );
        _reloadProducts(); // Restore the persisted value.
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: Text(
          'Products',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: _shop != null ? _navigateToAddProduct : null,
            tooltip: 'Add product',
          ),
        ],
      ),
      body: _isLoadingShop
          ? const LoadingView(message: 'Loading shop...')
          : _shop == null
          ? EmptyStateCard(
              title: 'No shop yet',
              subtitle: 'Create a shop first to start adding products.',
              actionLabel: 'Create shop',
              onAction: () {
                Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (_) =>
                            CreateEditShopScreen(shop: _shop),
                      ),
                    )
                    .then((_) => _loadShop());
              },
            )
          : _ProductsListView(
              key: ValueKey(_productsRevision),
              productService: _productService,
              shopId: _shop!.id,
              onAdd: _navigateToAddProduct,
              onNavigateToEdit: _navigateToEditProduct,
              onDelete: _deleteProduct,
              onToggleAvailability: _toggleAvailability,
            ),
    );
  }
}

class _ProductsListView extends StatefulWidget {
  const _ProductsListView({
    super.key,
    required this.productService,
    required this.shopId,
    required this.onAdd,
    required this.onNavigateToEdit,
    required this.onDelete,
    required this.onToggleAvailability,
  });

  final ProductService productService;
  final String shopId;
  final VoidCallback onAdd;
  final void Function(ProductModel) onNavigateToEdit;
  final void Function(ProductModel) onDelete;
  final void Function(ProductModel, bool) onToggleAvailability;

  @override
  State<_ProductsListView> createState() => _ProductsListViewState();
}

class _ProductsListViewState extends State<_ProductsListView> {
  late Future<List<ProductModel>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = widget.productService.getProductsForShop(widget.shopId);
  }

  Future<void> _refresh() async {
    final future = widget.productService.getProductsForShop(widget.shopId);
    setState(() => _productsFuture = future);
    try {
      await future;
    } catch (_) {
      // The FutureBuilder shows the error and leaves retry available.
    }
  }

  Widget _buildProductImage(BuildContext context, ProductModel product) {
    final cs = Theme.of(context).colorScheme;
    if (product.imageUrl == null) {
      return Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.inventory_2),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        product.imageUrl!,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        cacheWidth: 56,
        cacheHeight: 56,
        errorBuilder: (_, _, _) => const Icon(Icons.inventory_2),
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return FutureBuilder<List<ProductModel>>(
      future: _productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingView();
        }
        if (snapshot.hasError) {
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                EmptyStateCard(
                  title: 'Error loading products',
                  subtitle: snapshot.error.toString(),
                  actionLabel: 'Retry',
                  onAction: _refresh,
                ),
              ],
            ),
          );
        }

        final products = snapshot.data ?? [];
        if (products.isEmpty) {
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                EmptyStateCard(
                  title: 'No products yet',
                  subtitle: 'Add your first product to start selling.',
                  actionLabel: 'Add product',
                  onAction: widget.onAdd,
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final product = products[i];
              return Card(
                child: ListTile(
                  leading: _buildProductImage(context, product),
                  title: Text(
                    product.productName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontFamily: 'Fraunces',
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    '${AppFormatters.formatPrice(product.price)} • ${product.category}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontFamily: 'InstrumentSans',
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Switch(
                        value: product.isAvailable,
                        onChanged: (value) =>
                            widget.onToggleAvailability(product, value),
                      ),
                      IconButton(
                        icon: Icon(Icons.edit_outlined, color: cs.onSurface),
                        onPressed: () => widget.onNavigateToEdit(product),
                        tooltip: 'Edit product',
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline, color: cs.error),
                        onPressed: () => widget.onDelete(product),
                        tooltip: 'Delete product',
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
