import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_client.dart';
import '../../../core/constants/app_constants.dart';
import '../models/analytics_model.dart';
import 'analytics_calculator.dart';

class AnalyticsDrilldownService {
  Future<AnalyticsData> loadOverview() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final vendorId = user.id;
      final thirtyDaysAgo = DateTime.now()
          .subtract(const Duration(days: 30))
          .toIso8601String();

      final interactionsResponse = await supabase
          .from('interactions')
          .select('event_type, product_id, created_at, shop_id')
          .eq('vendor_id', vendorId)
          .gte('created_at', thirtyDaysAgo)
          .order('created_at', ascending: false);

      if (interactionsResponse.isEmpty) {
        return _emptyAnalyticsData();
      }

      final interactions = interactionsResponse as List<Map<String, dynamic>>;

      final productViewCounts = <String, int>{};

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
      final productNames = <String, String>{};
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

  Future<List<EventRow>> loadEventsForDay(DateTime day) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final vendorId = user.id;
      final startOfDay = DateTime(day.year, day.month, day.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final response = await supabase
          .from('interactions')
          .select('event_type, product_id, created_at')
          .eq('vendor_id', vendorId)
          .gte('created_at', startOfDay.toIso8601String())
          .lt('created_at', endOfDay.toIso8601String())
          .order('created_at', ascending: false)
          .limit(100);

      final events = response as List<Map<String, dynamic>>;
      return _enrichEvents(events);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load events: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load events: $e');
    }
  }

  Future<List<EventRow>> loadEventsForProduct(String productId) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final vendorId = user.id;
      final thirtyDaysAgo = DateTime.now()
          .subtract(const Duration(days: 30))
          .toIso8601String();

      final response = await supabase
          .from('interactions')
          .select('event_type, product_id, created_at')
          .eq('vendor_id', vendorId)
          .eq('product_id', productId)
          .inFilter('event_type', [
            EventType.productView,
            EventType.offerView,
            EventType.offerClick,
          ])
          .gte('created_at', thirtyDaysAgo)
          .order('created_at', ascending: false)
          .limit(100);

      final events = response as List<Map<String, dynamic>>;
      return _enrichEvents(events);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load events: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load events: $e');
    }
  }

  Future<List<EventRow>> loadEventsForType(String eventType) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final vendorId = user.id;
      final thirtyDaysAgo = DateTime.now()
          .subtract(const Duration(days: 30))
          .toIso8601String();

      final response = await supabase
          .from('interactions')
          .select('event_type, product_id, created_at')
          .eq('vendor_id', vendorId)
          .eq('event_type', eventType)
          .gte('created_at', thirtyDaysAgo)
          .order('created_at', ascending: false)
          .limit(100);

      final events = response as List<Map<String, dynamic>>;
      return _enrichEvents(events);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load events: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load events: $e');
    }
  }

  Future<List<EventRow>> loadEventsForHour(int hour) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final vendorId = user.id;
      final thirtyDaysAgo = DateTime.now()
          .subtract(const Duration(days: 30))
          .toIso8601String();

      final response = await supabase
          .from('interactions')
          .select('event_type, product_id, created_at')
          .eq('vendor_id', vendorId)
          .gte('created_at', thirtyDaysAgo)
          .order('created_at', ascending: false)
          .limit(500);

      final allEvents = response as List<Map<String, dynamic>>;
      final filtered = <Map<String, dynamic>>[];

      for (final event in allEvents) {
        final createdAt = DateTime.tryParse(event['created_at'] as String);
        if (createdAt != null && createdAt.toLocal().hour == hour) {
          filtered.add(event);
        }
        if (filtered.length >= 100) break;
      }

      return _enrichEvents(filtered);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load events: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load events: $e');
    }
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
          .select('id, product_name')
          .inFilter('id', productIds);

      final productNames = <String, String>{};
      for (final product in response as List) {
        productNames[product['id'] as String] =
            product['product_name'] as String? ?? 'Unknown';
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

  Future<List<EventRow>> _enrichEvents(
    List<Map<String, dynamic>> events,
  ) async {
    if (events.isEmpty) return [];

    final productIds = events
        .where((e) => e['product_id'] != null)
        .map((e) => e['product_id'] as String)
        .toSet();

    final productNames = <String, String>{};
    if (productIds.isNotEmpty) {
      try {
        final response = await supabase
            .from('products')
            .select('id, product_name')
            .inFilter('id', productIds.toList());

        for (final product in response as List) {
          productNames[product['id'] as String] =
              product['product_name'] as String? ?? 'Unknown';
        }
      } catch (_) {}
    }

    return events.map((e) {
      final productId = e['product_id'] as String?;
      final productName = productId != null ? productNames[productId] : null;
      final createdAt = DateTime.tryParse(e['created_at'] as String);
      final localTime = createdAt?.toLocal() ?? DateTime.now();

      return EventRow(
        eventType: e['event_type'] as String,
        productName: productName,
        localTime: localTime,
      );
    }).toList();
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
}

class EventRow {
  const EventRow({
    required this.eventType,
    required this.productName,
    required this.localTime,
  });

  final String eventType;
  final String? productName;
  final DateTime localTime;

  String get eventLabel {
    switch (eventType) {
      case EventType.shopView:
        return 'Shop view';
      case EventType.productView:
        return 'Product view';
      case EventType.offerView:
        return 'Offer view';
      case EventType.offerClick:
        return 'Offer click';
      case EventType.enquiry:
        return 'Enquiry';
      default:
        return eventType;
    }
  }
}
