import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/offers/screens/offer_form_screen.dart';
import '../../../features/vendor/screens/create_edit_shop_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/offer_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/offer_card.dart';

class VendorOffersScreen extends StatefulWidget {
  const VendorOffersScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<VendorOffersScreen> createState() => _VendorOffersScreenState();
}

class _VendorOffersScreenState extends State<VendorOffersScreen> {
  final OfferService _offerService = OfferService();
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

  Future<void> _navigateToAddOffer() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => OfferFormScreen(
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

  Future<void> _navigateToEditOffer(OfferModel offer) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OfferFormScreen(
          shopId: _shop!.id,
          offer: offer,
        ),
      ),
    );
  }

  Future<void> _deleteOffer(OfferModel offer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Delete offer',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
        ),
        content: Text(
          'Are you sure you want to delete ${offer.title}?',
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
        await _offerService.deleteOffer(
          offerId: offer.id,
          shopId: _shop!.id,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Offer deleted'),
              backgroundColor: AppColors.navy,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete offer: $e'),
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
          'Offers',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: _shop != null ? _navigateToAddOffer : null,
            tooltip: 'Add offer',
          ),
        ],
      ),
      body: _isLoadingShop
          ? const LoadingView(message: 'Loading shop...')
          : _shop == null
              ? EmptyStateCard(
                  title: 'No shop yet',
                  subtitle: 'Create a shop first to start adding offers.',
                  actionLabel: 'Create shop',
                  onAction: _navigateToCreateEditShop,
                )
              : RefreshIndicator(
                  onRefresh: _loadShop,
                  child: StreamBuilder<List<OfferModel>>(
                    stream: _offerService.offersForShop(_shop!.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const LoadingView();
                      }
                      if (snapshot.hasError) {
                        return EmptyStateCard(
                          title: 'Error loading offers',
                          subtitle: snapshot.error.toString(),
                        );
                      }
                      final offers = snapshot.data ?? [];
                      if (offers.isEmpty) {
                        return EmptyStateCard(
                          title: 'No offers yet',
                          subtitle: 'Add your first offer to attract customers.',
                          actionLabel: 'Add offer',
                          onAction: _navigateToAddOffer,
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: offers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final offer = offers[i];
                          final isActive = offer.isActive;
                          return Dismissible(
                            key: ValueKey(offer.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                color: AppColors.danger,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(Icons.delete_outline, color: AppColors.white),
                            ),
                            confirmDismiss: (_) => _deleteOffer(offer).then((_) => true),
                            child: OfferCard(
                              offer: offer,
                              onTap: () => _navigateToEditOffer(offer),
                              shopId: _shop!.id,
                              vendorId: widget.profile.id,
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