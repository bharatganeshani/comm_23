import 'package:flutter/material.dart';
import '../../core/services/interaction_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../models/offer_model.dart';

class OfferCard extends StatefulWidget {
  const OfferCard({
    super.key,
    required this.offer,
    this.onTap,
    this.shopId,
    this.vendorId,
  });

  final OfferModel offer;
  final VoidCallback? onTap;
  final String? shopId;
  final String? vendorId;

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
    final isActive = widget.offer.isActive;

    return InkWell(
      onTap: _handleTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
            width: 1,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.offer.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontFamily: 'Fraunces',
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).textTheme.titleMedium?.color,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    widget.offer.discount,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'InstrumentSans',
                      color: Theme.of(context).textTheme.titleMedium?.color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              widget.offer.description.isNotEmpty
                  ? widget.offer.description
                  : 'Valid until $validDate',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    fontFamily: 'InstrumentSans',
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isActive
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).dividerTheme.color ?? Colors.transparent,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    isActive ? 'Active' : 'Expired',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'InstrumentSans',
                      color: isActive
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}