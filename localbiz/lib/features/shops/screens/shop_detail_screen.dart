import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/services/interaction_service.dart';
import '../../../core/session/session_controller.dart';
import '../../../widgets/shop_location_map.dart' show ShopLocationMap;
import '../../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart' show ShopModel;
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/offer_card.dart';
import '../../../shared/widgets/product_card.dart';
import '../../../shared/widgets/section_header.dart';

class ShopDetailScreen extends StatefulWidget {
  const ShopDetailScreen({super.key, required this.shop});

  final ShopModel shop;

  @override
  State<ShopDetailScreen> createState() => _ShopDetailScreenState();
}

class _ShopDetailScreenState extends State<ShopDetailScreen> {
  final ProductService _productService = ProductService();
  final OfferService _offerService = OfferService();
  final InteractionService _interactionService = InteractionService();

  bool _isLoading = true;
  int _galleryIndex = 0;
  List<ProductModel> _products = [];
  List<OfferModel> _offers = [];
  String? _productsError;
  String? _offersError;

  @override
  void initState() {
    super.initState();
    _loadData();
    _logShopView();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _productsError = null;
      _offersError = null;
    });

    List<ProductModel> products = [];
    List<OfferModel> offers = [];
    String? productsError;
    String? offersError;

    try {
      products = await _productService.getProductsForShop(
        widget.shop.id,
        availableOnly: true,
      );
    } catch (error) {
      productsError = error.toString();
    }

    try {
      offers = await _offerService.offersForShop(
        widget.shop.id,
        activeOnly: true,
      );
    } catch (error) {
      offersError = error.toString();
    }

    if (!mounted) return;
    setState(() {
      _products = products;
      _offers = offers;
      _productsError = productsError;
      _offersError = offersError;
      _isLoading = false;
    });
  }

  Future<void> _logShopView() async {
    await _interactionService.logShopView(
      shopId: widget.shop.id,
      vendorId: widget.shop.ownerId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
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
                  l10n.commonBack,
                  style: tt.bodyMedium?.copyWith(
                    color: cs.primary,
                    fontFamily: 'InstrumentSans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(background: _buildShopGallery(cs)),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.shop.shopName,
                              style: tt.headlineMedium?.copyWith(
                                fontFamily: 'Fraunces',
                                fontWeight: FontWeight.w600,
                                color: cs.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.shop.category,
                              style: tt.bodyMedium?.copyWith(
                                color: cs.onSurfaceVariant,
                                fontFamily: 'InstrumentSans',
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: cs.outline, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          widget.shop.isActive ? l10n.commonOpen : l10n.commonClosed,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontFamily: 'InstrumentSans',
                            color: widget.shop.isActive
                                ? cs.primary
                                : cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (widget.shop.description.isNotEmpty) ...[
                    Text(
                      widget.shop.description,
                      style: tt.bodyMedium?.copyWith(
                        color: cs.onSurface,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (widget.shop.address.isNotEmpty) ...[
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: cs.onSurfaceVariant,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.shop.address,
                            style: tt.bodyMedium?.copyWith(
                              color: cs.onSurface,
                              fontFamily: 'InstrumentSans',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  if (widget.shop.contactNumber.isNotEmpty) ...[
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 18,
                          color: cs.onSurfaceVariant,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.shop.contactNumber,
                          style: tt.bodyMedium?.copyWith(
                            color: cs.onSurface,
                            fontFamily: 'InstrumentSans',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (widget.shop.latitude != null &&
                      widget.shop.longitude != null) ...[
                    ShopLocationMap(
                      latitude: widget.shop.latitude!,
                      longitude: widget.shop.longitude!,
                      shopName: widget.shop.shopName,
                    ),
                    const SizedBox(height: 16),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.open_in_new, size: 18),
                          label: Text(l10n.shopOpenMapsButton),
                          onPressed: () => _openInMaps(widget.shop),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.chat_bubble_outline, size: 18),
                          label: Text(l10n.shopEnquire),
                          onPressed: () {
                            final session = context.read<SessionController>();
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => EnquirySheet(
                                shopId: widget.shop.id,
                                vendorId: widget.shop.ownerId,
                                customerId: session.userId ?? '',
                                productId: null,
                                shopName: widget.shop.shopName,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SectionHeader(title: l10n.listProducts),
                  const SizedBox(height: 10),
                  if (_isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (_productsError != null)
                    EmptyStateCard(
                      title: l10n.productErrorLoading,
                      subtitle: l10n.commonOperationFailed,
                      actionLabel: l10n.commonTryAgain,
                      onAction: _loadData,
                    )
                  else if (_products.isEmpty)
                    EmptyStateCard(
                      title: l10n.shopNoProductsYet,
                      subtitle: l10n.shopNoProductsHelp,
                    )
                  else
                    SizedBox(
                      height: 280,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (var i = 0; i < _products.length; i++) ...[
                              if (i > 0) const SizedBox(width: 12),
                              SizedBox(
                                width: 260,
                                child: ProductCard(
                                  product: _products[i],
                                  onTap: () {
                                    final session = context
                                        .read<SessionController>();
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => ProductDetailScreen(
                                          product: _products[i],
                                          customerId: session.userId ?? '',
                                          vendorId: widget.shop.ownerId,
                                          shopName: widget.shop.shopName,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: l10n.vendorOffers,
                    actionLabel: l10n.commonViewAll,
                    onActionTap: () {},
                  ),
                  const SizedBox(height: 10),
                  if (_isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (_offersError != null)
                    EmptyStateCard(
                      title: l10n.offerErrorLoading,
                      subtitle: l10n.commonOperationFailed,
                      actionLabel: l10n.commonTryAgain,
                      onAction: _loadData,
                    )
                  else if (_offers.isEmpty)
                    EmptyStateCard(
                      title: l10n.shopNoOffers,
                      subtitle: l10n.shopNoOffersHelp,
                    )
                  else
                    ..._offers.map(
                      (offer) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: OfferCard(
                          offer: offer,
                          shopId: widget.shop.id,
                          vendorId: widget.shop.ownerId,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopGallery(ColorScheme colors) {
    final images = widget.shop.imageUrls.isNotEmpty
        ? widget.shop.imageUrls
        : (widget.shop.imageUrl == null ? <String>[] : [widget.shop.imageUrl!]);
    if (images.isEmpty) {
      return Container(
        height: 240,
        color: colors.surfaceContainerHighest,
        child: Center(
          child: Icon(
            Icons.storefront,
            size: 64,
            color: colors.onSurfaceVariant,
          ),
        ),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          itemCount: images.length,
          onPageChanged: (index) => setState(() => _galleryIndex = index),
          itemBuilder: (context, index) => ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              images[index],
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: colors.surfaceContainerHighest,
                child: Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (images.length > 1)
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: index == _galleryIndex ? 18 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: index == _galleryIndex ? 0.95 : 0.55,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  void _openInMaps(ShopModel shop) {
    final address = shop.address;
    final uri = shop.latitude != null && shop.longitude != null
        ? Uri.parse(
            'https://www.openstreetmap.org/?mlat=${shop.latitude}&mlon=${shop.longitude}#map=17/${shop.latitude}/${shop.longitude}',
          )
        : address.isNotEmpty
        ? Uri.parse(
            'https://www.openstreetmap.org/search?query=${Uri.encodeComponent(address)}',
          )
        : null;
    if (uri == null) return;
    launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
