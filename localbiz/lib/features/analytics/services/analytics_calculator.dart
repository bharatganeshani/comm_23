import '../models/analytics_model.dart';

class AnalyticsCalculator {
  static AnalyticsData calculate({
    required List<Map<String, dynamic>> interactions,
    required Map<String, int> productViewCounts,
    required Map<String, String> productNames,
    DateTime? referenceDate,
  }) {
    final eventBreakdown = <String, int>{};
    int totalShopViews = 0;
    int totalProductViews = 0;
    int totalEnquiries = 0;
    int totalOfferInteractions = 0;

    for (final interaction in interactions) {
      final eventType = interaction['event_type'] as String;
      eventBreakdown[eventType] = (eventBreakdown[eventType] ?? 0) + 1;

      switch (eventType) {
        case 'shop_view':
          totalShopViews++;
          break;
        case 'product_view':
          totalProductViews++;
          final productId = interaction['product_id'] as String?;
          if (productId != null) {
            productViewCounts[productId] =
                (productViewCounts[productId] ?? 0) + 1;
          }
          break;
        case 'enquiry':
          totalEnquiries++;
          break;
        case 'offer_view':
        case 'offer_click':
          totalOfferInteractions++;
          break;
      }
    }

    final conversionRate = totalShopViews > 0
        ? (totalEnquiries / totalShopViews * 100)
        : null;

    final dailyShopViews = _calculateDailyShopViews(
      interactions,
      referenceDate,
    );
    final hourlyActivity = _calculateHourlyActivity(interactions);

    final topProducts = _calculateTopProducts(productViewCounts, productNames);

    return AnalyticsData(
      totalShopViews: totalShopViews,
      totalProductViews: totalProductViews,
      totalEnquiries: totalEnquiries,
      totalOfferInteractions: totalOfferInteractions,
      conversionRate: conversionRate,
      dailyShopViews: dailyShopViews,
      hourlyActivity: hourlyActivity,
      eventBreakdown: eventBreakdown,
      topProducts: topProducts,
    );
  }

  static List<DailyView> _calculateDailyShopViews(
    List<Map<String, dynamic>> interactions,
    DateTime? referenceDate,
  ) {
    final now = referenceDate ?? DateTime.now();
    final dailyViews = <DailyView>[];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      int count = 0;
      for (final interaction in interactions) {
        if (interaction['event_type'] == 'shop_view') {
          final createdAt = DateTime.tryParse(
            interaction['created_at'] as String,
          );
          if (createdAt != null &&
              createdAt.isAfter(
                startOfDay.subtract(const Duration(seconds: 1)),
              ) &&
              createdAt.isBefore(endOfDay)) {
            count++;
          }
        }
      }
      dailyViews.add(DailyView(date: date, count: count));
    }

    return dailyViews;
  }

  static List<int> _calculateHourlyActivity(
    List<Map<String, dynamic>> interactions,
  ) {
    final hourly = List.filled(24, 0);

    for (final interaction in interactions) {
      final createdAt = DateTime.tryParse(interaction['created_at'] as String);
      if (createdAt != null) {
        final localHour = createdAt.toLocal().hour;
        hourly[localHour]++;
      }
    }

    return hourly;
  }

  static List<TopProduct> _calculateTopProducts(
    Map<String, int> productViewCounts,
    Map<String, String> productNames,
  ) {
    final topProducts = <TopProduct>[];
    for (final entry in productViewCounts.entries) {
      final name = productNames[entry.key];
      if (name != null) {
        topProducts.add(
          TopProduct(
            productId: entry.key,
            productName: name,
            viewCount: entry.value,
          ),
        );
      }
    }

    topProducts.sort((a, b) => b.viewCount.compareTo(a.viewCount));
    return topProducts.take(5).toList();
  }
}
