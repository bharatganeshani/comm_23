import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/services/interaction_service.dart';
import '../../../widgets/shop_google_map.dart'
    show ShopGoogleMap;
import '../../../core/theme/app_theme.dart'
    show AppColors;
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart'
    show ShopModel;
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
    final address = widget.shop.address;
    if (address.isEmpty) return;

    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}',
    );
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

  Future<LatLng?> _geocodeAddress(String address) async {
    try {
      final geocoding = Geocoding();
      final locations = await geocoding.locationFromAddress(address);
      if (locations.isNotEmpty) {
        final place = locations.first;
        return LatLng(place.latitude, place.longitude);
      }
    } catch (_) {}
    return null;
  }

  Widget _buildMapSection() {
    final address = widget.shop.address;
    if (address.isEmpty) {
      return const SizedBox.shrink();
    }

    return FutureBuilder<LatLng?>(
      future: _geocodeAddress(address),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Location',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 200,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 8),
                      Text(
                        'Loading map...',
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Location',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 200,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.location_off,
                        size: 48,
                        color: AppColors.warning,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Could not locate address on map',
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: AppColors.warning),
                      ),
                    ],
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
                  style: TextButton.styleFrom(foregroundColor: AppColors.primary),
                ),
              ),
            ],
          );
        }

        final position = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Location',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            ShopGoogleMap(
              latitude: position.latitude,
              longitude: position.longitude,
              shopName: widget.shop.shopName,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _openInMaps,
                icon: const Icon(Icons.open_in_new, size: 18),
                label: const Text('Open in Maps'),
                style: TextButton.styleFrom(foregroundColor: AppColors.primary),
              ),
            ),
          ],
        );
      },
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
                        errorBuilder: (_, __, ___) => Container(
                          height: 200,
                          color: AppColors.background,
                          child: const Icon(Icons.broken_image, size: 48, color: AppColors.textSecondary),
                        ),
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
                    onActionTap: _products.isNotEmpty ? () {} : null,
                  ),
                  const SizedBox(height: 12),
                  if (_products.isEmpty)
                    const EmptyStateCard(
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
                        itemBuilder: (_, i) => ProductCard(
                          product: _products[i],
                          onTap: () => _onProductTap(_products[i]),
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  SectionHeader(title: 'Active Offers'),
                  const SizedBox(height: 12),
                  if (_offers.isEmpty)
                    const EmptyStateCard(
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

class _EnquirySheetContent extends StatefulWidget {
  const _EnquirySheetContent({
    required this.shopId,
    required this.vendorId,
    required this.customerId,
    required this.shopName,
  });

  final String shopId;
  final String vendorId;
  final String customerId;
  final String shopName;

  @override
  State<_EnquirySheetContent> createState() => _EnquirySheetContentState();
}

class _EnquirySheetContentState extends State<_EnquirySheetContent> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final enquiryService = EnquiryService();
      final interactionService = InteractionService();

      await enquiryService.sendEnquiry(
        shopId: widget.shopId,
        vendorId: widget.vendorId,
        customerId: widget.customerId,
        message: _messageController.text.trim(),
        productId: null,
      );

      await interactionService.logInteraction(
        eventType: 'enquiry',
        shopId: widget.shopId,
        vendorId: widget.vendorId,
        productId: null,
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Enquiry sent to ${widget.shopName}'),
            backgroundColor: AppColors.navy,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send enquiry: $e'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Enquire at ${widget.shopName}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontFamily: 'Fraunces',
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'General enquiry',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.slateText,
                  fontFamily: 'InstrumentSans',
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _messageController,
            maxLines: 4,
            maxLength: 500,
            style: const TextStyle(
              color: AppColors.navy,
              fontFamily: 'InstrumentSans',
            ),
            decoration: InputDecoration(
              hintText: 'Ask about stock, price or timing',
              hintStyle: const TextStyle(
                color: AppColors.slateText,
                fontFamily: 'InstrumentSans',
              ),
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.skyBlue),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.skyBlue),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.navy, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.danger),
              ),
              filled: true,
              fillColor: AppColors.white,
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Message is required';
              }
              if (v.trim().length < 10) {
                return 'Enter at least 10 characters so the shop knows what you need.';
              }
              if (v.trim().length > 500) {
                return 'Keep it under 500 characters.';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${_messageController.text.length}/500',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.slateText,
                    fontFamily: 'InstrumentSans',
                  ),
          ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                          ),
                        )
                      : const Text('Send enquiry'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}