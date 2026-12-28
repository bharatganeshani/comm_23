import 'package:flutter/material.dart';
import '../../core/services/interaction_service.dart';
import '../../core/utils/formatters.dart';
import '../../models/offer_model.dart';
import '../../l10n/app_localizations.dart';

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
      _interactionService.logOfferView(
        shopId: widget.shopId!,
        vendorId: widget.vendorId!,
      );
    }
  }

  void _handleTap() {
    if (widget.shopId != null && widget.vendorId != null) {
      _interactionService.logOfferClick(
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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return InkWell(
      onTap: _handleTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(
            color: colorScheme.onSurfaceVariant,
            width: 1,
            style: BorderStyle.solid, // Note: Flutter doesn't support dashed borders natively without custom painter
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.offer.shopName.isNotEmpty) ...[
              Text(
                widget.offer.shopName,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                  fontFamily: 'InstrumentSans',
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
            ],
            Text(
              widget.offer.title,
              style: textTheme.titleMedium?.copyWith(
                    fontFamily: 'Fraunces',
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (widget.offer.discount.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                widget.offer.discount,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.primary,
                  fontFamily: 'InstrumentSans',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            const SizedBox(height: 6),
            Text(
              widget.offer.description.isNotEmpty
                  ? widget.offer.description
                  : l10n.offerValidUntilDate(validDate),
              style: textTheme.bodySmall?.copyWith(
                    fontFamily: 'InstrumentSans',
                    color: colorScheme.onSurfaceVariant,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
