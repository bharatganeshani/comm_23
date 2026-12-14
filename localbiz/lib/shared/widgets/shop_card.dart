import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/shop_model.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({
    super.key,
    required this.shop,
    this.distanceKm,
    this.onTap,
    this.category,
    this.hours,
  });

  final ShopModel shop;
  final double? distanceKm;
  final VoidCallback? onTap;
  final String? category;
  final String? hours;

  @override
  Widget build(BuildContext context) {
    final displayCategory = category ?? shop.category;
    final displayHours = hours ?? 'Hours not available';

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
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontFamily: 'Fraunces',
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).textTheme.titleMedium?.color,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$displayCategory · $displayHours',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).textTheme.bodySmall?.color,
                              fontFamily: 'InstrumentSans',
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
                      '${distanceKm!.toStringAsFixed(1)} km',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).textTheme.bodySmall?.color,
                            fontFamily: 'InstrumentSans',
                          ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(
              height: 1,
              thickness: 1,
              color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}