import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/features/analytics/services/analytics_calculator.dart';

void main() {
  group('AnalyticsCalculator pure logic tests', () {
    final baseTime = DateTime(2026, 12, 15, 12, 0, 0);

    Map<String, dynamic> createInteraction({
      required String eventType,
      String? productId,
      DateTime? createdAt,
    }) {
      return <String, dynamic>{
        'event_type': eventType,
        'product_id': productId,
        'created_at': (createdAt ?? baseTime).toIso8601String(),
        'shop_id': 'shop1',
      };
    }

    test('calculateDailyShopViews fills missing days with zero and excludes older than 7 days', () {
      final interactions = [
        createInteraction(eventType: 'shop_view', createdAt: baseTime.subtract(const Duration(days: 0))),
        createInteraction(eventType: 'shop_view', createdAt: baseTime.subtract(const Duration(days: 0))),
        createInteraction(eventType: 'shop_view', createdAt: baseTime.subtract(const Duration(days: 1))),
        createInteraction(eventType: 'shop_view', createdAt: baseTime.subtract(const Duration(days: 3))),
        createInteraction(eventType: 'shop_view', createdAt: baseTime.subtract(const Duration(days: 10))),
        createInteraction(eventType: 'product_view', createdAt: baseTime),
      ];

      final result = AnalyticsCalculator.calculateDailyShopViews(
        interactions,
        now: DateTime(2026, 12, 15, 12, 0, 0),
      );

      expect(result.length, 7);
      expect(result[0].count, 0);
      expect(result[1].count, 0);
      expect(result[2].count, 0);
      expect(result[3].count, 1);
      expect(result[4].count, 0);
      expect(result[5].count, 1);
      expect(result[6].count, 2);
    });

    test('calculateTopProducts sorts by count descending and limits to 5', () {
      final productViewCounts = {
        'prod1': 10,
        'prod2': 50,
        'prod3': 5,
        'prod4': 100,
        'prod5': 25,
        'prod6': 75,
        'prod7': 30,
      };
      final productNames = {
        'prod1': 'Product 1',
        'prod2': 'Product 2',
        'prod3': 'Product 3',
        'prod4': 'Product 4',
        'prod5': 'Product 5',
        'prod6': 'Product 6',
        'prod7': 'Product 7',
      };

      final result = AnalyticsCalculator.calculateTopProducts(productViewCounts, productNames);

      expect(result.length, 5);
      expect(result[0].productId, 'prod4');
      expect(result[0].viewCount, 100);
      expect(result[1].productId, 'prod6');
      expect(result[1].viewCount, 75);
      expect(result[2].productId, 'prod2');
      expect(result[3].productId, 'prod7');
      expect(result[4].productId, 'prod5');
    });

    test('calculateEventBreakdown counts each type correctly', () {
      final interactions = [
        createInteraction(eventType: 'shop_view'),
        createInteraction(eventType: 'shop_view'),
        createInteraction(eventType: 'product_view'),
        createInteraction(eventType: 'offer_view'),
        createInteraction(eventType: 'offer_click'),
        createInteraction(eventType: 'enquiry'),
        createInteraction(eventType: 'enquiry'),
        createInteraction(eventType: 'enquiry'),
      ];

      final result = AnalyticsCalculator.calculateEventBreakdown(interactions);

      expect(result['shop_view'], 2);
      expect(result['product_view'], 1);
      expect(result['offer_view'], 1);
      expect(result['offer_click'], 1);
      expect(result['enquiry'], 3);
    });

    test('calculateHourlyActivity uses local time and returns 24 values', () {
      final interactions = [
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 15, 8, 0)),
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 15, 8, 30)),
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 15, 14, 0)),
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 15, 23, 0)),
      ];

      final result = AnalyticsCalculator.calculateHourlyActivity(interactions);

      expect(result.length, 24);
      expect(result[8], 2);
      expect(result[14], 1);
      expect(result[23], 1);
      expect(result[0], 0);
    });

    test('calculateEnquiryRate returns null when no shop views', () {
      expect(AnalyticsCalculator.calculateEnquiryRate(5, 0), isNull);
      expect(AnalyticsCalculator.calculateEnquiryRate(0, 0), isNull);
    });

    test('calculateEnquiryRate returns correct percentage', () {
      expect(AnalyticsCalculator.calculateEnquiryRate(5, 100), closeTo(5.0, 0.001));
      expect(AnalyticsCalculator.calculateEnquiryRate(10, 50), closeTo(20.0, 0.001));
      expect(AnalyticsCalculator.calculateEnquiryRate(1, 3), closeTo(33.333, 0.001));
    });

    test('calculateDailyShopViews day filter includes only events on that local day', () {
      final interactions = [
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 15, 0, 0)),
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 15, 23, 59)),
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 14, 23, 59)),
        createInteraction(eventType: 'shop_view', createdAt: DateTime(2026, 12, 16, 0, 0)),
      ];

      final result = AnalyticsCalculator.calculateDailyShopViews(
        interactions,
        now: DateTime(2026, 12, 16, 12),
      );

      final day15 = result.firstWhere((d) => d.date.day == 15);
      final day14 = result.firstWhere((d) => d.date.day == 14);
      final day16 = result.firstWhere((d) => d.date.day == 16);

      expect(day15.count, 2);
      expect(day14.count, 1);
      expect(day16.count, 1);
    });
  });
}