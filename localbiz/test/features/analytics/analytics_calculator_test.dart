import 'package:test/test.dart';
import 'package:localbiz/features/analytics/services/analytics_calculator.dart';

void main() {
  group('AnalyticsCalculator', () {
    final fixedNow = DateTime(2024, 6, 15, 12, 0, 0);

    Map<String, dynamic> createInteraction({
      required String eventType,
      String? productId,
      required DateTime createdAt,
    }) {
      return <String, dynamic>{
        'event_type': eventType,
        'product_id': productId,
        'created_at': createdAt.toIso8601String(),
      };
    }

    group('conversion rate', () {
      test('returns null when shop views is zero', () {
        final interactions = <Map<String, dynamic>>[];
        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
        );

        expect(result.conversionRate, isNull);
        expect(result.totalShopViews, equals(0));
        expect(result.totalEnquiries, equals(0));
      });

      test('calculates 25% for 3 enquiries and 12 shop views', () {
        final interactions = <Map<String, dynamic>>[];
        interactions.addAll(
          List.generate(
            12,
            (i) => createInteraction(
              eventType: 'shop_view',
              createdAt: fixedNow.subtract(Duration(hours: i)),
            ),
          ),
        );
        interactions.addAll(
          List.generate(
            3,
            (i) => createInteraction(
              eventType: 'enquiry',
              createdAt: fixedNow.subtract(Duration(hours: i + 20)),
            ),
          ),
        );

        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
        );

        expect(result.totalShopViews, equals(12));
        expect(result.totalEnquiries, equals(3));
        expect(result.conversionRate, equals(25.0));
      });

      test('calculates 10% for 10 enquiries and 100 shop views', () {
        final interactions = <Map<String, dynamic>>[];
        interactions.addAll(
          List.generate(
            100,
            (i) => createInteraction(
              eventType: 'shop_view',
              createdAt: fixedNow.subtract(Duration(hours: i)),
            ),
          ),
        );
        interactions.addAll(
          List.generate(
            10,
            (i) => createInteraction(
              eventType: 'enquiry',
              createdAt: fixedNow.subtract(Duration(hours: i + 150)),
            ),
          ),
        );

        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
        );

        expect(result.conversionRate, equals(10.0));
      });
    });

    group('daily shop views (last 7 days)', () {
      test('days with no activity count as 0', () {
        final interactions = <Map<String, dynamic>>[];
        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
          referenceDate: fixedNow,
        );

        expect(result.dailyShopViews.length, equals(7));
        for (final day in result.dailyShopViews) {
          expect(day.count, equals(0));
        }
      });

      test('counts shop views for each of the last 7 days', () {
        final interactions = <Map<String, dynamic>>[];
        // Today (day 0) - 3 views
        interactions.addAll([
          createInteraction(eventType: 'shop_view', createdAt: fixedNow),
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(hours: 2)),
          ),
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(hours: 5)),
          ),
        ]);
        // Yesterday (day 1) - 2 views
        interactions.addAll([
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(days: 1, hours: 2)),
          ),
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(days: 1, hours: 6)),
          ),
        ]);
        // 3 days ago (day 3) - 1 view
        interactions.add(
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(days: 3, hours: 1)),
          ),
        );

        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
          referenceDate: fixedNow,
        );

        expect(result.dailyShopViews.length, equals(7));
        // Day 0 (today) = 3
        expect(result.dailyShopViews[6].count, equals(3));
        // Day 1 (yesterday) = 2
        expect(result.dailyShopViews[5].count, equals(2));
        // Day 2 = 0
        expect(result.dailyShopViews[4].count, equals(0));
        // Day 3 = 1
        expect(result.dailyShopViews[3].count, equals(1));
        // Days 4, 5, 6 = 0
        expect(result.dailyShopViews[2].count, equals(0));
        expect(result.dailyShopViews[1].count, equals(0));
        expect(result.dailyShopViews[0].count, equals(0));
      });

      test('excludes rows older than 7 days', () {
        final interactions = <Map<String, dynamic>>[];
        // 8 days ago - should be excluded
        interactions.add(
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(days: 8, hours: 1)),
          ),
        );
        // 7 days ago at 23:59 - should be excluded (day 7 is not in last 7 days)
        interactions.add(
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(days: 7, hours: 1)),
          ),
        );
        // 6 days ago - should be included (day 6)
        interactions.add(
          createInteraction(
            eventType: 'shop_view',
            createdAt: fixedNow.subtract(const Duration(days: 6, hours: 1)),
          ),
        );

        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
          referenceDate: fixedNow,
        );

        // Day 6 (index 0) should have 1
        expect(result.dailyShopViews[0].count, equals(1));
        // All other days should be 0
        for (int i = 1; i < 7; i++) {
          expect(result.dailyShopViews[i].count, equals(0));
        }
        // totalShopViews counts all interactions, not just last 7 days
        expect(result.totalShopViews, equals(3));
      });
    });

    group('hourly activity (24 hours)', () {
      test('uses local time for hour counts', () {
        final interactions = <Map<String, dynamic>>[];
        // 14:30 local time
        interactions.add(
          createInteraction(
            eventType: 'shop_view',
            createdAt: DateTime(2024, 6, 15, 14, 30),
          ),
        );
        // 14:45 local time
        interactions.add(
          createInteraction(
            eventType: 'product_view',
            createdAt: DateTime(2024, 6, 15, 14, 45),
          ),
        );
        // 03:15 local time
        interactions.add(
          createInteraction(
            eventType: 'enquiry',
            createdAt: DateTime(2024, 6, 15, 3, 15),
          ),
        );
        // 23:59 local time
        interactions.add(
          createInteraction(
            eventType: 'offer_click',
            createdAt: DateTime(2024, 6, 15, 23, 59),
          ),
        );

        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
        );

        expect(result.hourlyActivity.length, equals(24));
        expect(result.hourlyActivity[14], equals(2)); // 2 PM
        expect(result.hourlyActivity[3], equals(1)); // 3 AM
        expect(result.hourlyActivity[23], equals(1)); // 11 PM
        expect(result.hourlyActivity[0], equals(0)); // midnight
      });

      test('all 24 hours present even with no data', () {
        final interactions = <Map<String, dynamic>>[];
        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
        );

        expect(result.hourlyActivity.length, equals(24));
        for (final count in result.hourlyActivity) {
          expect(count, equals(0));
        }
      });
    });

    group('event breakdown', () {
      test('counts each event type correctly', () {
        final interactions = <Map<String, dynamic>>[];
        interactions.addAll(
          List.generate(
            5,
            (i) =>
                createInteraction(eventType: 'shop_view', createdAt: fixedNow),
          ),
        );
        interactions.addAll(
          List.generate(
            3,
            (i) => createInteraction(
              eventType: 'product_view',
              createdAt: fixedNow,
            ),
          ),
        );
        interactions.addAll(
          List.generate(
            2,
            (i) => createInteraction(eventType: 'enquiry', createdAt: fixedNow),
          ),
        );
        interactions.addAll(
          List.generate(
            4,
            (i) =>
                createInteraction(eventType: 'offer_view', createdAt: fixedNow),
          ),
        );
        interactions.addAll(
          List.generate(
            1,
            (i) => createInteraction(
              eventType: 'offer_click',
              createdAt: fixedNow,
            ),
          ),
        );

        final result = AnalyticsCalculator.calculate(
          interactions: interactions,
          productViewCounts: {},
          productNames: {},
        );

        expect(result.eventBreakdown['shop_view'], equals(5));
        expect(result.eventBreakdown['product_view'], equals(3));
        expect(result.eventBreakdown['enquiry'], equals(2));
        expect(result.eventBreakdown['offer_view'], equals(4));
        expect(result.eventBreakdown['offer_click'], equals(1));
      });
    });

    group('top products', () {
      test('sorted descending by view count', () {
        final productViewCounts = {
          'product-1': 10,
          'product-2': 5,
          'product-3': 20,
          'product-4': 3,
        };
        final productNames = {
          'product-1': 'Product A',
          'product-2': 'Product B',
          'product-3': 'Product C',
          'product-4': 'Product D',
        };

        final result = AnalyticsCalculator.calculate(
          interactions: [],
          productViewCounts: productViewCounts,
          productNames: productNames,
        );

        expect(result.topProducts.length, equals(4));
        expect(result.topProducts[0].productName, equals('Product C'));
        expect(result.topProducts[0].viewCount, equals(20));
        expect(result.topProducts[1].productName, equals('Product A'));
        expect(result.topProducts[1].viewCount, equals(10));
        expect(result.topProducts[2].productName, equals('Product B'));
        expect(result.topProducts[2].viewCount, equals(5));
        expect(result.topProducts[3].productName, equals('Product D'));
        expect(result.topProducts[3].viewCount, equals(3));
      });

      test('limited to 5 products', () {
        final productViewCounts = <String, int>{};
        final productNames = <String, String>{};
        for (int i = 1; i <= 10; i++) {
          productViewCounts['product-$i'] = i * 10;
          productNames['product-$i'] = 'Product $i';
        }

        final result = AnalyticsCalculator.calculate(
          interactions: [],
          productViewCounts: productViewCounts,
          productNames: productNames,
        );

        expect(result.topProducts.length, equals(5));
        expect(result.topProducts[0].viewCount, equals(100)); // product-10
        expect(result.topProducts[4].viewCount, equals(60)); // product-6
      });

      test('excludes products without names', () {
        final productViewCounts = {'product-1': 10, 'product-2': 5};
        final productNames = {
          'product-1': 'Product A',
          // product-2 missing
        };

        final result = AnalyticsCalculator.calculate(
          interactions: [],
          productViewCounts: productViewCounts,
          productNames: productNames,
        );

        expect(result.topProducts.length, equals(1));
        expect(result.topProducts[0].productName, equals('Product A'));
      });

      test('empty list returns empty top products', () {
        final result = AnalyticsCalculator.calculate(
          interactions: [],
          productViewCounts: {},
          productNames: {},
        );

        expect(result.topProducts, isEmpty);
      });
    });

    group('empty interactions', () {
      test('returns zeros and empty lists, not exceptions', () {
        final result = AnalyticsCalculator.calculate(
          interactions: [],
          productViewCounts: {},
          productNames: {},
        );

        expect(result.totalShopViews, equals(0));
        expect(result.totalProductViews, equals(0));
        expect(result.totalEnquiries, equals(0));
        expect(result.totalOfferInteractions, equals(0));
        expect(result.conversionRate, isNull);
        expect(result.dailyShopViews.length, equals(7));
        expect(result.hourlyActivity.length, equals(24));
        expect(result.eventBreakdown, isEmpty);
        expect(result.topProducts, isEmpty);
        for (final day in result.dailyShopViews) {
          expect(day.count, equals(0));
        }
        for (final hour in result.hourlyActivity) {
          expect(hour, equals(0));
        }
      });
    });
  });
}
