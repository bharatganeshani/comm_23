import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/session/session_controller.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/offers/screens/offer_form_screen.dart';
import '../../../features/vendor/screens/create_edit_shop_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/offer_model.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/offer_card.dart';

class VendorOffersScreen extends StatefulWidget {
  const VendorOffersScreen({super.key});

  @override
  State<VendorOffersScreen> createState() => _VendorOffersScreenState();
}

class _VendorOffersScreenState extends State<VendorOffersScreen> {
  final OfferService _offerService = OfferService();
  final ShopService _shopService = ShopService();
  ShopModel? _shop;
  Future<List<OfferModel>>? _offersFuture;
  bool _isLoadingShop = true;

  String get _vendorId => context.read<SessionController>().userId!;

  @override
  void initState() {
    super.initState();
    _loadShop();
  }

  Future<void> _loadShop() async {
    try {
      final shop = await _shopService.getMyShop(_vendorId);
      if (mounted) {
        setState(() {
          _shop = shop;
          _offersFuture = shop == null
              ? Future.value(<OfferModel>[])
              : _offerService.offersForShop(shop.id);
          _isLoadingShop = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingShop = false);
    }
  }

  Future<void> _refreshOffers() async {
    final shop = _shop;
    if (shop == null) return;
    final future = _offerService.offersForShop(shop.id);
    setState(() => _offersFuture = future);
    try {
      await future;
    } catch (_) {
      // The FutureBuilder displays query failures and the retry action remains.
    }
  }

  Future<void> _navigateToAddOffer() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => OfferFormScreen(shopId: _shop!.id)),
    );
    if (result == true && mounted) await _refreshOffers();
  }

  Future<void> _navigateToCreateEditShop() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            CreateEditShopScreen(shop: _shop),
      ),
    );
    if (result == true) {
      _loadShop();
    }
  }

  Future<void> _navigateToEditOffer(OfferModel offer) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => OfferFormScreen(shopId: _shop!.id, offer: offer),
      ),
    );
    if (result == true && mounted) await _refreshOffers();
  }

  Future<bool> _deleteOffer(OfferModel offer) async {
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Delete offer',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        content: Text(
          'Are you sure you want to delete ${offer.title}?',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
            fontFamily: 'InstrumentSans',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancel', style: TextStyle(color: cs.onSurfaceVariant)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: cs.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || _shop == null) return false;
    try {
      await _offerService.deleteOffer(offerId: offer.id, shopId: _shop!.id);
      if (mounted) {
        await _refreshOffers();
        if (!mounted) return true;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Offer deleted'),
            backgroundColor: cs.primary,
          ),
        );
      }
      return true;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete offer: $e'),
            backgroundColor: cs.error,
          ),
        );
      }
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: Text(
          'Offers',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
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
              onRefresh: _refreshOffers,
              child: FutureBuilder<List<OfferModel>>(
                future: _offersFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LoadingView();
                  }
                  if (snapshot.hasError) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        EmptyStateCard(
                          title: 'Error loading offers',
                          subtitle: snapshot.error.toString(),
                          actionLabel: 'Retry',
                          onAction: _refreshOffers,
                        ),
                      ],
                    );
                  }
                  final offers = snapshot.data ?? [];
                  if (offers.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        EmptyStateCard(
                          title: 'No offers yet',
                          subtitle:
                              'Add your first offer to attract customers.',
                          actionLabel: 'Add offer',
                          onAction: _navigateToAddOffer,
                        ),
                      ],
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: offers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final offer = offers[i];
                      return Dismissible(
                        key: ValueKey(offer.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: cs.error,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.delete_outline, color: cs.onError),
                        ),
                        confirmDismiss: (_) => _deleteOffer(offer),
                        child: OfferCard(
                          offer: offer,
                          onTap: () => _navigateToEditOffer(offer),
                          shopId: _shop!.id,
                          vendorId: _vendorId,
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
