import 'package:fl_chart/fl_chart.dart';

class AnalyticsData {
  const AnalyticsData({
    required this.totalShopViews,
    required this.totalProductViews,
    required this.totalEnquiries,
    required this.totalOfferInteractions,
    required this.conversionRate,
    required this.dailyShopViews,
    required this.hourlyActivity,
    required this.eventBreakdown,
    required this.topProducts,
    this.isDemo = false,
  });

  final int totalShopViews;
  final int totalProductViews;
  final int totalEnquiries;
  final int totalOfferInteractions;
  final double? conversionRate;
  final List<DailyView> dailyShopViews;
  final List<int> hourlyActivity;
  final Map<String, int> eventBreakdown;
  final List<TopProduct> topProducts;
  final bool isDemo;

  bool get hasData =>
      totalShopViews > 0 ||
      totalProductViews > 0 ||
      totalEnquiries > 0 ||
      totalOfferInteractions > 0;
}

class DailyView {
  const DailyView({required this.date, required this.count});

  final DateTime date;
  final int count;
}

class TopProduct {
  const TopProduct({
    required this.productId,
    required this.productName,
    required this.viewCount,
  });

  final String productId;
  final String productName;
  final int viewCount;
}

class FlChartData {
  const FlChartData({
    required this.lineChartData,
    required this.barChartData,
    required this.pieChartData,
    required this.hourlyBarChartData,
  });

  final LineChartData lineChartData;
  final BarChartData barChartData;
  final PieChartData pieChartData;
  final BarChartData hourlyBarChartData;
}
