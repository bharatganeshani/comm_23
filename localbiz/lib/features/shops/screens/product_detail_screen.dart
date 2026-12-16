import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as flutter_material show SliverAppBar, FlexibleSpaceBar;
import 'package:provider/provider.dart';
import '../../../core/services/interaction_service.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/session/session_controller.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../../features/shops/screens/shop_detail_screen.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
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

  @override
  void initState() {
    super.initState();
    _logProductView();
  }

  Future<void> _logProductView() async {
    if (widget.vendorId != null) {
      await _interactionService.logProductView(
        shopId: widget.product.shopId,
        vendorId: widget.vendorId!,
        productId: widget.product.id,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveVendorId = widget.vendorId;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.background,
      body: CustomScrollView(
        slivers: [
          flutter_material.SliverAppBar(
            backgroundColor: cs.background,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  foregroundColor: cs.primary,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Back',
                  style: tt.bodyMedium?.copyWith(
                        color: cs.primary,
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
                            color: cs.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.inventory_2,
                              size: 64,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ),
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            height: 240,
                            decoration: BoxDecoration(
                              color: cs.surfaceContainerHighest,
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
                        color: cs.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.inventory_2,
                          size: 64,
                          color: cs.onSurfaceVariant,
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
                              style: tt.headlineMedium?.copyWith(
                                    fontFamily: 'Fraunces',
                                    fontWeight: FontWeight.w600,
                                    color: cs.onSurface,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.product.category,
                              style: tt.bodyMedium?.copyWith(
                                    color: cs.onSurfaceVariant,
                                    fontFamily: 'InstrumentSans',
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          border: Border.all(color: cs.outline, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          AppFormatters.formatPrice(widget.product.price),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'InstrumentSans',
                            color: cs.onSurface,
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
                        color: widget.product.isAvailable ? cs.primary : cs.outline,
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
                            color: widget.product.isAvailable ? cs.primary : cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (widget.product.description.isNotEmpty) ...[
                    Text(
                      'Description',
                      style: tt.titleMedium?.copyWith(
                            fontFamily: 'Fraunces',
                            fontWeight: FontWeight.w600,
                            color: cs.onSurface,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.product.description,
                      style: tt.bodyMedium?.copyWith(
                            color: cs.onSurface,
                            fontFamily: 'InstrumentSans',
                          ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (widget.shopName != null) ...[
                    Divider(color: cs.outline, height: 1),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.storefront_outlined, size: 18, color: cs.onSurfaceVariant),
                        const SizedBox(width: 8),
                        Text(
                          widget.shopName!,
                          style: tt.titleMedium?.copyWith(
                                fontFamily: 'Fraunces',
                                fontWeight: FontWeight.w600,
                                color: cs.onSurface,
                              ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ShopDetailScreen(
                                  shop: ShopModel(
                                    id: '',
                                    ownerId: effectiveVendorId ?? '',
                                    shopName: widget.shopName!,
                                    category: '',
                                    description: '',
                                    address: '',
                                    latitude: null,
                                    longitude: null,
                                    contactNumber: '',
                                    imageUrl: null,
                                    imageUrls: const [],
                                    isActive: true,
                                    createdAt: DateTime.now(),
                                  ),
                                ),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: cs.primary,
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'View shop',
                            style: tt.bodySmall?.copyWith(
                                  color: cs.primary,
                                  fontFamily: 'InstrumentSans',
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          if (effectiveVendorId != null)
            ElevatedButton(
              onPressed: () {
                final session = context.read<SessionController>();
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => EnquirySheet(
                    shopId: widget.product.shopId,
                    vendorId: effectiveVendorId,
                    customerId: session.userId ?? widget.customerId,
                    productId: widget.product.id,
                    productName: widget.product.productName,
                    shopName: widget.shopName,
                  ),
                );
              },
              child: const Text('Enquire about this product'),
            ),
          ],
        ),
    );
  }
}