import 'package:flutter/material.dart';
import '../../core/utils/formatters.dart';
import '../../l10n/app_localizations.dart';
import '../../models/shop_model.dart';
import '../../features/enquiries/widgets/enquiry_sheet.dart';
import '../../models/user_profile.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({
    super.key,
    required this.shop,
    this.distanceKm,
    this.onTap,
    this.category,
    this.hours,
    this.customerProfile,
    this.showEnquireButton = false,
  });

  final ShopModel shop;
  final double? distanceKm;
  final VoidCallback? onTap;
  final String? category;
  final String? hours;
  final UserProfile? customerProfile;
  final bool showEnquireButton;

  void _openEnquirySheet(BuildContext context) {
    if (customerProfile == null) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => EnquirySheet(
        shopId: shop.id,
        vendorId: shop.ownerId,
        customerId: customerProfile!.id,
        productId: null,
        shopName: shop.shopName,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final displayCategory = category ?? shop.category;
    final displayHours = hours ?? l10n.mapHoursUnknown;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final secondaryColor = colorScheme.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shop.shopName,
                        style: textTheme.titleLarge?.copyWith(
                              fontFamily: 'Fraunces',
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSurface,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$displayCategory · $displayHours',
                        style: textTheme.bodySmall?.copyWith(
                              fontFamily: 'InstrumentSans',
                              color: secondaryColor,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (distanceKm != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(
                      AppFormatters.formatDistance(distanceKm!),
                      style: textTheme.bodySmall?.copyWith(
                            fontFamily: 'InstrumentSans',
                            color: secondaryColor,
                          ),
                    ),
                  ),
                if (showEnquireButton && customerProfile != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: IconButton(
                      icon: Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                      onPressed: () => _openEnquirySheet(context),
                      tooltip: l10n.shopEnquire,
                      style: IconButton.styleFrom(
                        backgroundColor: colorScheme.primaryContainer,
                        foregroundColor: colorScheme.primary,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(
              height: 1,
              thickness: 1,
              color: colorScheme.outline,
            ),
          ],
        ),
      ),
    );
  }
}
