import 'package:flutter/material.dart' as flutter_material show SliverAppBar, FlexibleSpaceBar;
import 'package:material_ui/material_ui.dart' hide SliverAppBar, FlexibleSpaceBar;
import 'package:provider/provider.dart';
import '../../../core/services/supabase_client.dart';
import '../../../core/services/interaction_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/picture_slot.dart';
import '../../../shared/widgets/section_header.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.customerId,
    this.vendorId,
    this.shopName,
  });

  final ProductModel product;
  final String customerId;
  final String? vendorId;
  final String? shopName;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final InteractionService _interactionService = InteractionService();
  bool _isLoadingShop = true;
  ShopModel? _shop;

  @override
  void initState() {
    super.initState();
    _loadShop();
    _logProductView();
  }

  Future<void> _loadShop() async {
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('id', widget.product.shopId)
          .maybeSingle();

      if (!mounted) return;
      if (response != null) {
        setState(() {
          _shop = ShopModel.fromMap(response);
          _isLoadingShop = false;
        });
      } else {
        setState(() => _isLoadingShop = false);
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingShop = false);
    }
  }

  Future<void> _logProductView() async {
    if (widget.vendorId != null) {
      await _interactionService.logInteraction(
        eventType: 'product_view',
        shopId: widget.product.shopId,
        vendorId: widget.vendorId!,
        productId: widget.product.id,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveVendorId = widget.vendorId ?? _shop?.ownerId;

    return Scaffold(
      backgroundColor: AppColors.beige,
      body: CustomScrollView(
        slivers: [
          flutter_material.SliverAppBar(
            backgroundColor: AppColors.beige,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.navy,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Back',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.navy,
                        fontFamily: 'InstrumentSans',
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ),
            flexibleSpace: flutter_material.FlexibleSpaceBar(
              background: widget.product.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        widget.product.imageUrl!,
                        width: double.infinity,
                        height: 240,
                        fit: BoxFit.cover,
                        cacheWidth: 400,
                        cacheHeight: 240,
                        errorBuilder: (_, _, _) => Container(
                          height: 240,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.inventory_2,
                              size: 64,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            height: 240,
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Center(
                              child: SizedBox(
                                width: 30,
                                height: 30,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  : Container(
                      height: 240,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.inventory_2,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
        ),
        ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.product.productName,
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    fontFamily: 'Fraunces',
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.navy,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.product.category,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.slateText,
                                    fontFamily: 'InstrumentSans',
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.slate, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          AppFormatters.formatPrice(widget.product.price),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'InstrumentSans',
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: widget.product.isAvailable ? AppColors.navy : AppColors.slate,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.product.isAvailable ? 'In stock' : 'Out of stock',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontFamily: 'InstrumentSans',
                            color: widget.product.isAvailable ? AppColors.navy : AppColors.slateText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (widget.product.description.isNotEmpty) ...[
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontFamily: 'Fraunces',
                            fontWeight: FontWeight.w600,
                            color: AppColors.navy,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.product.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.navy,
                            fontFamily: 'InstrumentSans',
                          ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (_shop != null || widget.shopName != null) ...[
                    const Divider(color: AppColors.skyBlue, height: 1),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.storefront_outlined, size: 18, color: AppColors.slateText),
                        const SizedBox(width: 8),
                        Text(
                          widget.shopName ?? _shop?.shopName ?? 'Unknown shop',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontFamily: 'Fraunces',
                                fontWeight: FontWeight.w600,
                                color: AppColors.navy,
                              ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            if (_shop != null) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => ShopDetailScreen(
                                    shop: _shop!,
                                    customerId: widget.customerId,
                                  ),
                                ),
                              );
                            }
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.navy,
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'View shop',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.navy,
                                  fontFamily: 'InstrumentSans',
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 24),
                  if (effectiveVendorId != null)
                    ElevatedButton(
                      onPressed: () => showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => EnquirySheet(
                          shopId: widget.product.shopId,
                          vendorId: effectiveVendorId!,
                          customerId: widget.customerId,
                          productId: widget.product.id,
                          productName: widget.product.productName,
                          shopName: widget.shopName ?? _shop?.shopName,
                        ),
                      ),
                      child: const Text('Enquire about this product'),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}