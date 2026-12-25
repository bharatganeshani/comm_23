import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shopshot/core/theme/app_theme.dart';
import 'package:shopshot/features/analytics/screens/analytics_screen.dart';
import 'package:shopshot/features/analytics/models/analytics_model.dart';
import 'package:shopshot/features/analytics/services/analytics_drilldown_service.dart';

class _StubDrilldownService extends AnalyticsDrilldownService {
  @override
  Future<AnalyticsData> loadOverview() async {
    return AnalyticsData(
      totalShopViews: 100,
      totalProductViews: 50,
      totalEnquiries: 5,
      totalOfferInteractions: 10,
      conversionRate: 5.0,
      dailyShopViews: [
        DailyView(date: DateTime(2026, 12, 9), count: 10),
        DailyView(date: DateTime(2026, 12, 10), count: 15),
        DailyView(date: DateTime(2026, 12, 11), count: 8),
        DailyView(date: DateTime(2026, 12, 12), count: 20),
        DailyView(date: DateTime(2026, 12, 13), count: 12),
        DailyView(date: DateTime(2026, 12, 14), count: 18),
        DailyView(date: DateTime(2026, 12, 15), count: 17),
      ],
      hourlyActivity: List.generate(24, (i) => i < 12 ? i * 2 : (24 - i) * 2),
      eventBreakdown: {
        'shop_view': 100,
        'product_view': 50,
        'offer_view': 8,
        'offer_click': 2,
        'enquiry': 5,
      },
      topProducts: [
        TopProduct(productId: 'p1', productName: 'Red pen', viewCount: 25),
        TopProduct(productId: 'p2', productName: 'Blue notebook', viewCount: 15),
        TopProduct(productId: 'p3', productName: 'Eraser', viewCount: 10),
      ],
    );
  }

  @override
  Future<List<EventRow>> loadEventsForDay(DateTime day) async => [];

  @override
  Future<List<EventRow>> loadEventsForProduct(String productId) async => [];

  @override
  Future<List<EventRow>> loadEventsForType(String eventType) async => [];

  @override
  Future<List<EventRow>> loadEventsForHour(int hour) async => [];
}

void main() {
  group('AnalyticsScreen smoke tests', () {
    testWidgets('AnalyticsScreen builds with stub data in light theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              child: AnalyticsScreen.forTesting(
                embedded: true,
                drilldownService: _StubDrilldownService(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Analytics'), findsOneWidget);
      expect(find.text('Shop views, last 7 days'), findsOneWidget);
      expect(find.text('Top products'), findsOneWidget);
      expect(find.text('What customers do'), findsOneWidget);
      expect(find.text('Busiest hours'), findsOneWidget);
    });

    testWidgets('AnalyticsScreen builds with stub data in dark theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: SingleChildScrollView(
              child: AnalyticsScreen.forTesting(
                embedded: true,
                drilldownService: _StubDrilldownService(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Analytics'), findsOneWidget);
      expect(find.text('Shop views, last 7 days'), findsOneWidget);
      expect(find.text('Top products'), findsOneWidget);
      expect(find.text('What customers do'), findsOneWidget);
      expect(find.text('Busiest hours'), findsOneWidget);
    });

    testWidgets('AnalyticsScreen shows summary cards with stub data', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              child: AnalyticsScreen.forTesting(
                embedded: true,
                drilldownService: _StubDrilldownService(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Shop views'), findsOneWidget);
      expect(find.text('Product views'), findsOneWidget);
      expect(find.text('Enquiries'), findsOneWidget);
      expect(find.text('Offer clicks'), findsOneWidget);
      expect(find.text('100'), findsWidgets);
      expect(find.text('50'), findsWidgets);
      expect(find.text('5'), findsWidgets);
      expect(find.text('10'), findsWidgets);
    });

    testWidgets('AnalyticsScreen shows conversion rate', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              child: AnalyticsScreen.forTesting(
                embedded: true,
                drilldownService: _StubDrilldownService(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Enquiry rate'), findsOneWidget);
      expect(find.text('5.0%'), findsOneWidget);
    });

    testWidgets('AnalyticsScreen does not throw exception', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              child: AnalyticsScreen.forTesting(
                embedded: true,
                drilldownService: _StubDrilldownService(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      // If we reach here without exception, the test passes
    });
  });
}