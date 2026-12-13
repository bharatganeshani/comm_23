import 'package:url_launcher/url_launcher.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/services/interaction_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/products/services/product_service.dart';
import '../../../features/shops/screens/product_detail_screen.dart';
import '../../../models/offer_model.dart';
import '../../../models/product_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/offer_card.dart';
import '../../../shared/widgets/picture_slot.dart';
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
      final productsFuture = _productService.productsForShop(widget.shop.id).first;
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

  @override
  Widget build(BuildContext context) {
    final hasLocation = widget.shop.latitude != null && widget.shop.longitude != null;

    return Scaffold(
      backgroundColor: AppColors.beige,
      body: _isLoading
          ? const LoadingView()
          : CustomScrollView(
              slivers: [
                SliverAppBar(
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
                  flexibleSpace: FlexibleSpaceBar(
                    background: PictureSlot(
                      imageUrl: widget.shop.imageUrl,
                      height: 170,
                      radius: 12,
                      placeholderLabel: 'Shop photo',
                    ),
                  ),
                  expandedHeight: 170,
                  pinned: true,
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildContent(context, hasLocation),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildContent(BuildContext context, bool hasLocation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.shop.shopName,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
                fontSize: 26,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          '${widget.shop.category} · Hours not available · Distance unknown',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.slateText,
                fontFamily: 'InstrumentSans',
              ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.shop.address.isNotEmpty
              ? widget.shop.address
              : 'Address not provided',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.navy,
                fontFamily: 'InstrumentSans',
              ),
        ),
        if (hasLocation) ...[
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: 110,
              width: double.infinity,
              color: AppColors.skyBlue,
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(widget.shop.latitude!, widget.shop.longitude!),
                  zoom: 15,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId(widget.shop.id),
                    position: LatLng(widget.shop.latitude!, widget.shop.longitude!),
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
            child: TextButton(
              onPressed: _openInMaps,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.navy,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Open in map app',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.navy,
                      fontFamily: 'InstrumentSans',
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: widget.shop.contactNumber.isNotEmpty ? _makeCall : null,
                child: const Text('Call'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => _showEnquirySheet(context),
                child: const Text('Enquire'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        SectionHeader(title: 'Products'),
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
              itemBuilder: (_, i) =>
                  ProductCard(product: _products[i], onTap: () => _onProductTap(_products[i])),
            ),
          ),
        const SizedBox(height: 24),
        SectionHeader(title: 'Offers'),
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
      ],
    );
  }

  void _showEnquirySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: _EnquirySheetContent(
          shopId: widget.shop.id,
          vendorId: widget.shop.ownerId,
          customerId: widget.customerId,
          shopName: widget.shop.shopName,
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