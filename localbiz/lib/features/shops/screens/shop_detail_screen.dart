import 'package:url_launcher/url_launcher.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/services/interaction_service.dart';
import '../../../core/services/supabase_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/offer_card.dart';
import '../../../shared/widgets/product_card.dart';
import '../../../shared/widgets/section_header.dart';

class ShopDetailScreen extends StatefulWidget {
  const ShopDetailScreen({
    super.key,
    required this.shop,
    required this.customerId,
  });

  final ShopModel shop;
  final String customerId;

  @override
  State<ShopDetailScreen> createState() => _ShopDetailScreenState();
}

class _ShopDetailScreenState extends State<ShopDetailScreen> {
  final ProductService _productService = ProductService();
  final OfferService _offerService = OfferService();
  final InteractionService _interactionService = InteractionService();

  bool _isLoading = true;
  List<ProductModel> _products = [];
  List<OfferModel> _offers = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    _logShopView();
  }

  Future<void> _loadData() async {
    try {
      final productsFuture = _productService.getProductsForShop(widget.shop.id).first;
      final offersFuture = _offerService.getActiveOffers();

      final results = await Future.wait([
        productsFuture,
        offersFuture,
      ]);

      if (!mounted) return;
      final products = (results[0] as List)
          .map((e) => ProductModel.fromMap(e))
          .toList();
      final offers = (results[1] as List)
          .map((e) => OfferModel.fromMap(e))
          .where((o) => o.shopId == widget.shop.id)
          .toList();
      setState(() {
        _products = products;
        _offers = offers;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _logShopView() async {
    await _interactionService.logInteraction(
      eventType: 'shop_view',
      shopId: widget.shop.id,
      vendorId: widget.shop.ownerId,
    );
  }

  Future<void> _makeCall() async {
    final uri = Uri.parse('tel:${widget.shop.contactNumber}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch phone dialer')),
        );
      }
    }
  }

  void _onProductTap(ProductModel product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          product: product,
          customerId: widget.customerId,
          vendorId: widget.shop.ownerId,
          shopName: widget.shop.shopName,
        ),
      ),
    );
  }

  Future<void> _openInMaps() async {
    final lat = widget.shop.latitude;
    final lng = widget.shop.longitude;
    if (lat == null || lng == null) return;

    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open Google Maps')),
        );
      }
    }
  }

  Widget _buildMapSection() {
    final lat = widget.shop.latitude;
    final lng = widget.shop.longitude;

    if (lat == null || lng == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Location', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 200,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(lat, lng),
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: MarkerId(widget.shop.id),
                  position: LatLng(lat, lng),
                  infoWindow: InfoWindow(title: widget.shop.shopName),
                ),
              },
              onMapCreated: (controller) {},
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _openInMaps,
            icon: const Icon(Icons.open_in_new, size: 18),
            label: const Text('Open in Maps'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.shop.shopName)),
      body: _isLoading
          ? const LoadingView()
          : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (widget.shop.imageUrl != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        widget.shop.imageUrl!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.shop.category,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (widget.shop.description.isNotEmpty) ...[
                    Text(
                      widget.shop.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                  ],
                  const Divider(),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.shop.address.isNotEmpty
                              ? widget.shop.address
                              : 'Address not provided',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone_outlined, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        widget.shop.contactNumber.isNotEmpty
                            ? widget.shop.contactNumber
                            : 'Contact not provided',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const Spacer(),
                      if (widget.shop.contactNumber.isNotEmpty)
                        AppButton(
                          label: 'Call',
                          icon: Icons.call,
                          onPressed: _makeCall,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildMapSection(),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Products',
                    actionLabel: _products.isNotEmpty ? 'View all' : null,
                    onActionTap: _products.isNotEmpty
                        ? () {}
                        : null,
                  ),
                  const SizedBox(height: 12),
                  if (_products.isEmpty)
                    const EmptyStateCard(
                      icon: Icons.inventory_2_outlined,
                      title: 'No products yet',
                      subtitle: 'This shop has not listed any products.',
                    )
                  else
                    SizedBox(
                      height: 174,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _products.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (_, i) =>
                            ProductCard(product: _products[i], onTap: () => _onProductTap(_products[i])),
                      ),
                    ),
                  const SizedBox(height: 24),
                  SectionHeader(title: 'Active Offers'),
                  const SizedBox(height: 12),
                  if (_offers.isEmpty)
                    const EmptyStateCard(
                      icon: Icons.local_offer_outlined,
                      title: 'No active offers',
                      subtitle: 'Check back later for deals.',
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
                  const SizedBox(height: 24),
                  if (widget.shop.contactNumber.isNotEmpty)
                    AppButton(
                      label: 'Enquire about this shop',
                      icon: Icons.chat_bubble_outline_rounded,
                      onPressed: () => showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => EnquirySheet(
                          shopId: widget.shop.id,
                          vendorId: widget.shop.ownerId,
                          customerId: widget.customerId,
                          shopName: widget.shop.shopName,
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}