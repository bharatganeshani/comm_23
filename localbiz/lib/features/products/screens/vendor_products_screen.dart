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
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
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
              backgroundColor: AppColors.error,
            ),
          );
        }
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
                  onAction: () {
                    Navigator.of(context)
                        .push(
                          MaterialPageRoute(
                            builder: (_) => const CreateEditShopScreen(),
                          ),
                        )
                        .then((_) => _loadShop());
                  },
                )
              : _ProductsListView(
                  productService: _productService,
                  shopId: _shop!.id,
                  onNavigateToEdit: _navigateToEditProduct,
                  onDelete: _deleteProduct,
                  onToggleAvailability: _toggleAvailability,
                  onTogglePopular: _togglePopular,
                ),
    );
  }
}

class _ProductsListView extends StatelessWidget {
  const _ProductsListView({
    required this.productService,
    required this.shopId,
    required this.onNavigateToEdit,
    required this.onDelete,
    required this.onToggleAvailability,
    required this.onTogglePopular,
  });

  final ProductService productService;
  final String shopId;
  final void Function(ProductModel) onNavigateToEdit;
  final void Function(ProductModel) onDelete;
  final void Function(ProductModel, bool) onToggleAvailability;
  final void Function(ProductModel, bool) onTogglePopular;

  Widget _buildLoadingWidget() {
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
  }

  Widget _buildProductImage(ProductModel product) {
    if (product.imageUrl == null) {
      return Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.background,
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
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _buildLoadingWidget();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ProductModel>>(
      stream: productService.productsForShop(shopId),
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
            onAction: () {},
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            final product = products[i];
            return Card(
              child: ListTile(
                leading: _buildProductImage(product),
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.productName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontFamily: 'Fraunces',
                              fontWeight: FontWeight.w600,
                              color: AppColors.navy,
                            ),
                      ),
                    ),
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
                  '${AppFormatters.formatPrice(product.price)} • ${product.category}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.slateText,
                        fontFamily: 'InstrumentSans',
                      ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Tooltip(
                      message: 'Toggle availability',
                      child: Switch(
                        value: product.isAvailable,
                        onChanged: (val) => onToggleAvailability(product, val),
                      ),
                    ),
                    Tooltip(
                      message: 'Toggle popular',
                      child: Switch(
                        value: product.isPopular,
                        onChanged: (val) => onTogglePopular(product, val),
                        activeThumbColor: AppColors.primary,
                      ),
                    ),
                    PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          onNavigateToEdit(product);
                        } else if (value == 'delete') {
                          onDelete(product);
                        }
                      },
                      itemBuilder: (_) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit'),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete', style: TextStyle(color: AppColors.error)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
<<<<<<< HEAD
            );
=======
              );
>>>>>>> origin/feature/dark-swap
          },
        );
      },
    );
<<<<<<< HEAD
  }
}
=======
   }
}
>>>>>>> origin/feature/dark-swap
