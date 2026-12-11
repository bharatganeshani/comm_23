import 'package:material_ui/material_ui.dart';

import '../../core/services/interaction_service.dart';
import '../../core/theme/app_theme.dart';
import '../../models/offer_model.dart';
import '../../core/utils/formatters.dart';

class OfferCard extends StatefulWidget {
  const OfferCard({
    super.key,
    required this.offer,
    this.onTap,
    this.shopId,
    this.vendorId,
    this.referenceDate,
  });

  final OfferModel offer;
  final VoidCallback? onTap;
  final String? shopId;
  final String? vendorId;
  final DateTime? referenceDate;

  @override
  State<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends State<OfferCard> {
  final InteractionService _interactionService = InteractionService();
  bool _viewLogged = false;

  void _logOfferView() {
    if (!_viewLogged && widget.shopId != null && widget.vendorId != null) {
      _viewLogged = true;
      _interactionService.logInteraction(
        eventType: 'offer_view',
        shopId: widget.shopId!,
        vendorId: widget.vendorId!,
      );
    }
  }

  void _handleTap() {
    if (widget.shopId != null && widget.vendorId != null) {
      _interactionService.logInteraction(
        eventType: 'offer_click',
        shopId: widget.shopId!,
        vendorId: widget.vendorId!,
      );
    }
    widget.onTap?.call();
  }

  @override
  void initState() {
    super.initState();
    _logOfferView();
  }

  @override
  void didUpdateWidget(covariant OfferCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.offer.id != widget.offer.id) {
      _viewLogged = false;
      _logOfferView();
    }
  }

  @override
  Widget build(BuildContext context) {
    final validDate = AppFormatters.formatDate(widget.offer.validUntil);
    final referenceDate = widget.referenceDate ?? DateTime.now();
    final isActive = widget.offer.isActiveAt(referenceDate);

    return Card(
      child: InkWell(
        onTap: _handleTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.primarySoft
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.offer.discount,
                  style: TextStyle(
                    color: isActive
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.offer.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.offer.description.isNotEmpty
                          ? widget.offer.description
                          : 'Valid until $validDate',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.success.withValues(alpha: 0.1)
                            : AppColors.textSecondary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isActive ? 'Active' : 'Expired',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: isActive
                              ? AppColors.success
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
