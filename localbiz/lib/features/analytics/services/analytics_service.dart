import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_client.dart';
import '../../../core/constants/app_constants.dart';
import '../models/analytics_model.dart'
    show AnalyticsData, DailyView, TopProduct;
import 'analytics_calculator.dart';

class AnalyticsService {
  Future<AnalyticsData> fetchVendorAnalytics() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final vendorId = user.id;
      final shopIds = await _fetchVendorShopIds(vendorId);
      if (shopIds.isEmpty) {
        return _emptyAnalyticsData();
      }
      final thirtyDaysAgo = DateTime.now()
          .toUtc()
          .subtract(const Duration(days: 30))
          .toIso8601String();

      final interactionsResponse = await supabase
          .from('interactions')
          .select('event_type, product_id, created_at, shop_id')
          .inFilter('shop_id', shopIds)
          .gte('created_at', thirtyDaysAgo)
          .order('created_at', ascending: false);

      if (interactionsResponse.isEmpty) {
        return _emptyAnalyticsData();
      }

      final interactions = interactionsResponse;

      final productViewCounts = <String, int>{};
      final productNames = <String, String>{};

      for (final interaction in interactions) {
        if (interaction['event_type'] == EventType.productView) {
          final productId = interaction['product_id'] as String?;
          if (productId != null) {
            productViewCounts[productId] =
                (productViewCounts[productId] ?? 0) + 1;
          }
        }
      }

      final topProducts = await _fetchTopProducts(productViewCounts, vendorId);
      for (final product in topProducts) {
        productNames[product.productId] = product.productName;
      }

      final analyticsData = AnalyticsCalculator.calculate(
        interactions: interactions,
        productViewCounts: productViewCounts,
        productNames: productNames,
      );

      return analyticsData;
    } on PostgrestException catch (e) {
      throw Exception('Failed to load analytics: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load analytics: $e');
    }
  }

  Future<List<String>> _fetchVendorShopIds(String vendorId) async {
    final response = await supabase
        .from('shops')
        .select('id')
        .eq('owner_id', vendorId);

    return (response as List).map((shop) => shop['id'] as String).toList();
  }

  AnalyticsData _emptyAnalyticsData() {
    final now = DateTime.now();
    final dailyViews = <DailyView>[];
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      dailyViews.add(DailyView(date: date, count: 0));
    }

    return AnalyticsData(
      totalShopViews: 0,
      totalProductViews: 0,
      totalEnquiries: 0,
      totalOfferInteractions: 0,
      conversionRate: null,
      dailyShopViews: dailyViews,
      hourlyActivity: List.filled(24, 0),
      eventBreakdown: {},
      topProducts: [],
    );
  }

  Future<List<TopProduct>> _fetchTopProducts(
    Map<String, int> productViewCounts,
    String vendorId,
  ) async {
    if (productViewCounts.isEmpty) return [];

    final productIds = productViewCounts.keys.toList();

    try {
      final response = await supabase
          .from('products')
          .select('id, product_name, shop_id')
          .inFilter('id', productIds);

      final Map<String, String> productNames = {};
      final Set<String> vendorShopIds = {};

      for (final product in response as List) {
        productNames[product['id'] as String] =
            product['product_name'] as String? ?? 'Unknown';
        vendorShopIds.add(product['shop_id'] as String);
      }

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
    } catch (_) {
      return [];
    }
  }
}
