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
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/picture_slot.dart';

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
    } catch (_) {
      if (mounted) setState(() => _isLoadingShop = false);
    }
  }

  Future<void> _navigateToAddProduct() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(
          shopId: _shop!.id,
        ),
      ),
    );
    if (result == true && mounted) {
      // Stream will auto-refresh
    }
  }

  Future<void> _navigateToCreateEditShop() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CreateEditShopScreen(shop: _shop),
      ),
    );
    if (result == true) {
      _loadShop();
    }
  }

  Future<void> _navigateToEditProduct(ProductModel product) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(
          shopId: _shop!.id,
          product: product,
        ),
      ),
    );
  }

  Future<void> _deleteProduct(ProductModel product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Delete product',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
        ),
        content: Text(
          'Are you sure you want to delete ${product.productName}?',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.slateText,
                fontFamily: 'InstrumentSans',
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.slateText),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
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
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Product deleted'),
              backgroundColor: AppColors.navy,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete product: $e'),
              backgroundColor: AppColors.danger,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: AppBar(
        title: Text(
          'Products',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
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
                  onAction: _navigateToCreateEditShop,
                )
              : RefreshIndicator(
                  onRefresh: _loadShop,
                  child: StreamBuilder<List<ProductModel>>(
                    stream: _productService.productsForShop(_shop!.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const LoadingView();
                      }
                      if (snapshot.hasError) {
                        return EmptyStateCard(
                          title: 'Error loading products',
                          subtitle: snapshot.error.toString(),
                        );
                      }
                      final products = snapshot.data ?? [];
                      if (products.isEmpty) {
                        return EmptyStateCard(
                          title: 'No products yet',
                          subtitle: 'Add your first product to start selling.',
                          actionLabel: 'Add product',
                          onAction: _navigateToAddProduct,
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: products.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final product = products[i];
                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.skyBlue, width: 0.5),
                            ),
                            child: ListTile(
                              leading: PictureSlot(
                                imageUrl: product.imageUrl,
                                height: 56,
                                width: 56,
                                radius: 8,
                                placeholderLabel: 'Product',
                              ),
                              title: Text(
                                product.productName,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontFamily: 'Fraunces',
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.navy,
                                    ),
                              ),
                              subtitle: Text(
                                '${AppFormatters.formatPrice(product.price)} • ${product.category}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.slateText,
                                      fontFamily: 'InstrumentSans',
                                    ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.edit_outlined, color: AppColors.navy),
                                    onPressed: () => _navigateToEditProduct(product),
                                    tooltip: 'Edit product',
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete_outline, color: AppColors.danger),
                                    onPressed: () => _deleteProduct(product),
                                    tooltip: 'Delete product',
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