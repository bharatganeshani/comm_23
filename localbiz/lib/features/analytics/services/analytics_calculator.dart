import '../models/analytics_model.dart';
import '../../../core/constants/app_constants.dart';

class AnalyticsCalculator {
  static AnalyticsData calculate({
    required List<Map<String, dynamic>> interactions,
    required Map<String, int> productViewCounts,
    required Map<String, String> productNames,
    DateTime? now,
  }) {
    final effectiveCounts = Map<String, int>.from(productViewCounts);
    final eventBreakdown = <String, int>{};
    int totalShopViews = 0;
    int totalProductViews = 0;
    int totalEnquiries = 0;
    int totalOfferInteractions = 0;

    for (final interaction in interactions) {
      final eventType = interaction['event_type'] as String;
      eventBreakdown[eventType] = (eventBreakdown[eventType] ?? 0) + 1;

      switch (eventType) {
        case EventType.shopView:
          totalShopViews++;
          break;
        case EventType.productView:
          totalProductViews++;
          final productId = interaction['product_id'] as String?;
          if (productId != null && productViewCounts.isEmpty) {
            effectiveCounts[productId] = (effectiveCounts[productId] ?? 0) + 1;
          }
          break;
        case EventType.enquiry:
          totalEnquiries++;
          break;
        case EventType.offerView:
        case EventType.offerClick:
          totalOfferInteractions++;
          break;
      }
    }

    final conversionRate = calculateEnquiryRate(totalEnquiries, totalShopViews);

    final dailyShopViews = calculateDailyShopViews(interactions, now: now);
    final hourlyActivity = calculateHourlyActivity(interactions);
    final topProducts = calculateTopProducts(effectiveCounts, productNames);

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

  static List<DailyView> calculateDailyShopViews(
    List<Map<String, dynamic>> interactions, {
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final dailyViews = <DailyView>[];

    for (int i = 6; i >= 0; i--) {
      final date = reference.subtract(Duration(days: i));
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      int count = 0;
      for (final interaction in interactions) {
        if (interaction['event_type'] == EventType.shopView) {
          final createdAt = DateTime.tryParse(interaction['created_at'] as String);
          if (createdAt != null &&
              !createdAt.isBefore(startOfDay) &&
              createdAt.isBefore(endOfDay)) {
            count++;
          }
        }
      }
      dailyViews.add(DailyView(date: date, count: count));
    }

    return dailyViews;
  }

  static List<int> calculateHourlyActivity(List<Map<String, dynamic>> interactions) {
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

  static List<TopProduct> calculateTopProducts(
    Map<String, int> productViewCounts,
    Map<String, String> productNames,
  ) {
    final topProducts = <TopProduct>[];
    for (final entry in productViewCounts.entries) {
      final name = productNames[entry.key];
      if (name != null) {
        topProducts.add(TopProduct(
          productId: entry.key,
          productName: name,
          viewCount: entry.value,
        ));
      }
    }

    topProducts.sort((a, b) => b.viewCount.compareTo(a.viewCount));
    return topProducts.take(5).toList();
  }

  static Map<String, int> calculateEventBreakdown(List<Map<String, dynamic>> interactions) {
    final eventBreakdown = <String, int>{};
    for (final interaction in interactions) {
      final eventType = interaction['event_type'] as String;
      eventBreakdown[eventType] = (eventBreakdown[eventType] ?? 0) + 1;
    }
    return eventBreakdown;
  }

  static double? calculateEnquiryRate(int totalEnquiries, int totalShopViews) {
    return totalShopViews > 0 ? (totalEnquiries / totalShopViews * 100) : null;
  }
}