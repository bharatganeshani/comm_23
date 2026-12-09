import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../features/offers/screens/offer_form_screen.dart';
import '../../../features/vendor/screens/create_edit_shop_screen.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/offer_model.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';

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
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingShop = false);
      }
    }
  }

  Future<void> _navigateToAddOffer() async {
    if (_shop == null) return;
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => OfferFormScreen(shopId: _shop!.id),
      ),
    );
    if (result == true && mounted) {
      setState(() {});
    }
  }

  Future<void> _navigateToEditOffer(OfferModel offer) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => OfferFormScreen(shopId: _shop!.id, offer: offer),
      ),
    );
    if (result == true && mounted) {
      setState(() {});
    }
  }

  Future<void> _deleteOffer(OfferModel offer) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Offer'),
        content: Text('Are you sure you want to delete "${offer.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _offerService.deleteOffer(
        offerId: offer.id,
        shopId: _shop!.id,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${offer.title} deleted'),
            backgroundColor: AppColors.success,
          ),
        );
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers'),
        actions: [
          if (_shop != null)
            IconButton(
              icon: const Icon(Icons.add_rounded),
              onPressed: _navigateToAddOffer,
              tooltip: 'Add offer',
            ),
        ],
      ),
      body: _isLoadingShop
          ? const LoadingView(message: 'Loading shop...')
          : _shop == null
              ? EmptyStateCard(
                  icon: Icons.storefront_outlined,
                  title: 'No shop yet',
                  subtitle: 'Create a shop first to start adding offers.',
                  action: AppButton(
                    label: 'Create shop',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              const CreateEditShopScreen(),
                        ),
                      ).then((_) => _loadShop());
                    },
                  ),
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
                          icon: Icons.error_outline,
                          title: 'Error loading offers',
                          subtitle: snapshot.error.toString(),
                        );
                      }
                      final offers = snapshot.data ?? [];
                      if (offers.isEmpty) {
                        return EmptyStateCard(
                          icon: Icons.local_offer_outlined,
                          title: 'No offers yet',
                          subtitle: 'Add your first offer to attract customers.',
                          action: AppButton(
                            label: 'Add offer',
                            onPressed: _navigateToAddOffer,
                          ),
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: offers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final offer = offers[i];
                          final isActive = offer.isActive;
                          return Card(
                            child: ListTile(
                              leading: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? AppColors.primarySoft
                                      : AppColors.background,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  offer.discount,
                                  style: TextStyle(
                                    color: isActive
                                        ? AppColors.primary
                                        : AppColors.textSecondary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              title: Text(offer.title),
                              subtitle: Text(
                                'Valid until ${AppFormatters.formatDate(offer.validUntil)} • '
                                '${isActive ? "Active" : "Expired"}',
                                style: TextStyle(
                                  color: isActive
                                      ? AppColors.success
                                      : AppColors.textSecondary,
                                  fontWeight:
                                      isActive ? FontWeight.w600 : FontWeight.w400,
                                ),
                              ),
                              trailing: PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    _navigateToEditOffer(offer);
                                  } else if (value == 'delete') {
                                    _deleteOffer(offer);
                                  }
                                },
                                itemBuilder: (_) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Text('Delete',
                                        style: TextStyle(
                                            color: AppColors.error)),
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