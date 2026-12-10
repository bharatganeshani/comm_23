import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/products/screens/product_form_screen.dart';
import '../../../features/vendor/screens/create_edit_shop_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';

class VendorProductsScreen extends StatefulWidget {
  const VendorProductsScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<VendorProductsScreen> createState() => _VendorProductsScreenState();
}

class _VendorProductsScreenState extends State<VendorProductsScreen> {
  final ProductService _productService = ProductService();
  final ShopService _shopService = ShopService();
  ShopModel? _shop;
  bool _isLoadingShop = true;

  @override
  void initState() {
    super.initState();
    _loadShop();
  }

  Future<void> _loadShop() async {
    try {
      final shop = await _shopService.getMyShop(widget.profile.id);
      if (mounted) {
        setState(() {
          _shop = shop;
          _isLoadingShop = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingShop = false);
      }
    }
  }

  Future<void> _navigateToAddProduct() async {
    if (_shop == null) return;
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(shopId: _shop!.id),
      ),
    );
    if (result == true && mounted) {
      setState(() {}); // Refresh the stream
    }
  }

  Future<void> _navigateToEditProduct(ProductModel product) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(shopId: _shop!.id, product: product),
      ),
    );
    if (result == true && mounted) {
      setState(() {});
    }
  }

  Future<void> _deleteProduct(ProductModel product) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Product'),
        content: Text('Are you sure you want to delete "${product.productName}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _productService.deleteProduct(
        productId: product.id,
        shopId: _shop!.id,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${product.productName} deleted'),
            backgroundColor: AppColors.success,
          ),
        );
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _toggleAvailability(ProductModel product, bool isAvailable) async {
    try {
      await _productService.setAvailability(
        productId: product.id,
        shopId: _shop!.id,
        isAvailable: isAvailable,
      );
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
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update availability: $e'),
            backgroundColor: AppColors.error,
          ),
        );
        setState(() {}); // Reset the switch
      }
    }
  }

  Future<void> _togglePopular(ProductModel product, bool isPopular) async {
    try {
      await _productService.setPopular(
        productId: product.id,
        shopId: _shop!.id,
        isPopular: isPopular,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isPopular
                  ? '${product.productName} marked as popular'
                  : '${product.productName} removed from popular',
            ),
            backgroundColor: AppColors.success,
          ),
        );
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update popular status: $e'),
            backgroundColor: AppColors.error,
          ),
        );
        setState(() {}); // Reset the switch
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          if (_shop != null)
            IconButton(
              icon: const Icon(Icons.add_rounded),
              onPressed: _navigateToAddProduct,
              tooltip: 'Add product',
            ),
        ],
      ),
      body: _isLoadingShop
          ? const LoadingView(message: 'Loading shop...')
          : _shop == null
              ? EmptyStateCard(
                  icon: Icons.storefront_outlined,
                  title: 'No shop yet',
                  subtitle: 'Create a shop first to start adding products.',
                  action: AppButton(
                    label: 'Create shop',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              const CreateEditShopScreen(),
                        ),
                      ).then((_) => _loadShop());
                    },
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadShop,
                  child: StreamBuilder<List<ProductModel>>(
                    stream: _productService.getProductsForShop(_shop!.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const LoadingView();
                      }
                      if (snapshot.hasError) {
                        return EmptyStateCard(
                          icon: Icons.error_outline,
                          title: 'Error loading products',
                          subtitle: snapshot.error.toString(),
                        );
                      }
                      final products = snapshot.data ?? [];
                      if (products.isEmpty) {
                        return EmptyStateCard(
                          icon: Icons.inventory_2_outlined,
                          title: 'No products yet',
                          subtitle:
                              'Add your first product to start selling.',
                          action: AppButton(
                            label: 'Add product',
                            onPressed: _navigateToAddProduct,
                          ),
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: products.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final product = products[i];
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
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.inventory_2),
                                      ),
                                    )
                                  : Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        color: AppColors.background,
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.inventory_2),
                                    ),
                              title: Row(
                                children: [
                                  Expanded(child: Text(product.productName)),
                                  if (product.isPopular)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Text(
                                        'Popular',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              subtitle: Text(
                                '${AppFormatters.formatPrice(product.price)} \u2022 ${product.category}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Tooltip(
                                    message: 'Toggle availability',
                                    child: Switch(
                                      value: product.isAvailable,
                                      onChanged: (val) =>
                                          _toggleAvailability(product, val),
                                    ),
                                  ),
                                  Tooltip(
                                    message: 'Toggle popular',
                                    child: Switch(
                                      value: product.isPopular,
                                      onChanged: (val) =>
                                          _togglePopular(product, val),
                                      activeThumbColor: AppColors.primary,
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    onSelected: (value) {
                                      if (value == 'edit') {
                                        _navigateToEditProduct(product);
                                      } else if (value == 'delete') {
                                        _deleteProduct(product);
                                      }
                                    },
                                    itemBuilder: (_) => [
                                      const PopupMenuItem(
                                        value: 'edit',
                                        child: Text('Edit'),
                                      ),
                                      const PopupMenuItem(
                                        value: 'delete',
                                        child: Text('Delete',
                                            style: TextStyle(
                                                color: AppColors.error)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
    );
  }
}
