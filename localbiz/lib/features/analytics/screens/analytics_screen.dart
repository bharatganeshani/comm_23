import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../features/analytics/services/analytics_drilldown_service.dart';
import '../../../features/analytics/models/analytics_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/section_header.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key, this.embedded = false})
    : _drilldownService = null;

  const AnalyticsScreen.forTesting({
    super.key,
    this.embedded = false,
    required this._drilldownService,
  });

  final bool embedded;
  final AnalyticsDrilldownService? _drilldownService;

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  bool _isLoading = true;
  AnalyticsData? _analyticsData;
  String? _errorMessage;

  bool _isLoadingDay = false;
  bool _isLoadingProduct = false;
  bool _isLoadingType = false;
  bool _isLoadingHour = false;

  @override
  void initState() {
    super.initState();
    _loadAnalytics();
  }

  Future<void> _loadAnalytics() async {
    final service = widget._drilldownService ?? AnalyticsDrilldownService();
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await service.loadOverview();
      if (mounted) {
        setState(() {
          _analyticsData = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceFirst('Exception: ', '');
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.embedded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(child: SectionHeader(title: 'Analytics')),
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: _loadAnalytics,
                tooltip: 'Refresh analytics',
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildContent(embedded: true),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Analytics',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: _loadAnalytics,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _buildContent(embedded: false),
    );
  }

  Widget _buildContent({required bool embedded}) {
    if (_isLoading) {
      return const LoadingView(message: 'Loading analytics...');
    }
    if (_errorMessage != null) {
      return EmptyStateCard(
        title: 'Failed to load analytics',
        subtitle: _errorMessage!,
        actionLabel: 'Retry',
        onAction: _loadAnalytics,
      );
    }
    if (_analyticsData == null || !_analyticsData!.hasData) {
      return const EmptyStateCard(
        title: 'No activity yet',
        subtitle: 'Views appear here when customers open your shop.',
      );
    }

    final sections = [
      if (_analyticsData!.isDemo) ...[
        _buildDemoDataBanner(),
        const SizedBox(height: 16),
      ],
      _buildSummaryCards(),
      const SizedBox(height: 24),
      _buildConversionRateCard(),
      const SizedBox(height: 24),
      _buildLineChartCard(),
      const SizedBox(height: 24),
      _buildTopProductsCard(),
      const SizedBox(height: 24),
      _buildEventBreakdownCard(),
      const SizedBox(height: 24),
      _buildHourlyChartCard(),
    ];

    if (embedded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: sections,
      );
    }
    return RefreshIndicator(
      onRefresh: _loadAnalytics,
      child: ListView(padding: const EdgeInsets.all(16), children: sections),
    );
  }

  Widget _buildDemoDataBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.auto_awesome_outlined,
            color: Theme.of(context).colorScheme.onSecondaryContainer,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Demo data - sample activity for preview',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.3,
      children: [
        _StatCard(
          label: 'Shop views',
          value: _analyticsData!.totalShopViews.toString(),
          color: Theme.of(context).colorScheme.primary,
        ),
        _StatCard(
          label: 'Product views',
          value: _analyticsData!.totalProductViews.toString(),
          color: Theme.of(context).colorScheme.primary,
        ),
        _StatCard(
          label: 'Enquiries',
          value: _analyticsData!.totalEnquiries.toString(),
          color: Theme.of(context).colorScheme.primary,
        ),
        _StatCard(
          label: 'Offer clicks',
          value: _analyticsData!.totalOfferInteractions.toString(),
          color: Theme.of(context).colorScheme.primary,
        ),
      ],
    );
  }

  Widget _buildConversionRateCard() {
    final rate = _analyticsData!.conversionRate;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Enquiry rate',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
              fontFamily: 'InstrumentSans',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            rate != null ? '${rate.toStringAsFixed(1)}%' : 'No views yet',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w600,
              color: Theme.of(context).textTheme.headlineSmall?.color,
              fontSize: 22,
            ),
          ),
          if (rate != null) ...[
            const SizedBox(height: 4),
            Text(
              '${_analyticsData!.totalEnquiries} enquiries / ${_analyticsData!.totalShopViews} shop views',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).textTheme.bodySmall?.color,
                fontFamily: 'InstrumentSans',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLineChartCard() {
    final dailyViews = _analyticsData!.dailyShopViews;

    if (dailyViews.isEmpty) {
      return _emptyChartCard(
        'Shop views, last 7 days',
        'No activity yet. Views appear here when customers open your shop.',
      );
    }

    return _ChartCard(
      title: 'Shop views, last 7 days',
      caption: 'Tap a day to see events',
      isLoading: _isLoadingDay,
      child: _buildInteractiveLineChart(dailyViews),
    );
  }

  Widget _buildInteractiveLineChart(List<DailyView> dailyViews) {
    final maxY = dailyViews
        .map((d) => d.count)
        .fold(0, (a, b) => a > b ? a : b);
    final maxYFinal = (maxY == 0) ? 10 : (maxY * 1.2).ceil();

    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= dailyViews.length)
                    return const SizedBox();
                  final date = dailyViews[value.toInt()].date;
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      DateFormat('E').format(date),
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 35,
                interval: (maxYFinal / 4).ceilToDouble(),
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      value.toInt().toString(),
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: (dailyViews.length - 1).toDouble(),
          minY: 0,
          maxY: maxYFinal.toDouble(),
          lineTouchData: LineTouchData(
            enabled: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => Theme.of(context).colorScheme.surface,
              tooltipBorderRadius: BorderRadius.circular(8),
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  final idx = spot.spotIndex;
                  if (idx >= dailyViews.length) return null;
                  final view = dailyViews[idx];
                  return LineTooltipItem(
                    '${view.count} views\n${DateFormat('MMM d').format(view.date)}',
                    TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontFamily: 'InstrumentSans',
                      fontSize: 12,
                    ),
                  );
                }).toList();
              },
            ),
            handleBuiltInTouches: true,
            touchCallback: (event, response) {
              if (event is FlTapUpEvent &&
                  response?.lineBarSpots?.isNotEmpty == true) {
                final spot = response!.lineBarSpots!.first;
                final idx = spot.spotIndex;
                if (idx < dailyViews.length) {
                  _onDayTapped(dailyViews[idx].date);
                }
              }
            },
          ),
          lineBarsData: [
            LineChartBarData(
              spots: dailyViews.asMap().entries.map((e) {
                return FlSpot(e.key.toDouble(), e.value.count.toDouble());
              }).toList(),
              isCurved: true,
              color: Theme.of(context).colorScheme.primary,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) =>
                    FlDotCirclePainter(
                      radius: 4,
                      color: Theme.of(context).colorScheme.primary,
                      strokeWidth: 2,
                      strokeColor: Theme.of(context).colorScheme.surface,
                    ),
              ),
              belowBarData: BarAreaData(
                show: true,
                color: Theme.of(context).colorScheme.primary
                    .withValues(alpha: 0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopProductsCard() {
    final topProducts = _analyticsData!.topProducts;

    if (topProducts.isEmpty) {
      return _emptyChartCard(
        'Top products',
        'No activity yet. Views appear here when customers open your shop.',
      );
    }

    return _ChartCard(
      title: 'Top products',
      caption: 'Tap a product to see its views',
      isLoading: _isLoadingProduct,
      child: _buildInteractiveBarChart(topProducts),
    );
  }

  Widget _buildInteractiveBarChart(List<TopProduct> topProducts) {
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: (topProducts.first.viewCount * 1.2).ceilToDouble(),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 60,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= topProducts.length)
                    return const SizedBox();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      topProducts[value.toInt()].productName,
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 35,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      value.toInt().toString(),
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => Theme.of(context).colorScheme.surface,
              tooltipBorderRadius: BorderRadius.circular(8),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                if (groupIndex >= topProducts.length) return null;
                final product = topProducts[groupIndex];
                return BarTooltipItem(
                  '${product.productName}\n${product.viewCount} views',
                  TextStyle(
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                    fontFamily: 'InstrumentSans',
                    fontSize: 12,
                  ),
                );
              },
            ),
            touchCallback: (event, response) {
              if (event is FlTapUpEvent && response?.spot != null) {
                final index = response!.spot!.touchedBarGroupIndex;
                if (index < topProducts.length) {
                  _onProductTapped(topProducts[index]);
                }
              }
            },
          ),
          barGroups: topProducts.asMap().entries.map((e) {
            final isTop = e.key == 0;
            return BarChartGroupData(
              x: e.key,
              barRods: [
                BarChartRodData(
                  toY: e.value.viewCount.toDouble(),
                  color: isTop
                      ? Theme.of(context).colorScheme.secondary
                      : Theme.of(context).colorScheme.primary,
                  width: 20,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildEventBreakdownCard() {
    final eventBreakdown = _analyticsData!.eventBreakdown;

    if (eventBreakdown.isEmpty) {
      return _emptyChartCard(
        'What customers do',
        'No activity yet. Views appear here when customers open your shop.',
      );
    }

    final slices = _buildPieSlices(eventBreakdown);

    return _ChartCard(
      title: 'What customers do',
      caption: 'Tap a slice to see events of that type',
      isLoading: _isLoadingType,
      showLegend: true,
      legendItems: slices
          .map(
            (s) => _LegendItem(color: s.color, label: s.label, count: s.value),
          )
          .toList(),
      child: _buildInteractivePieChart(slices),
    );
  }

  List<_PieSliceData> _buildPieSlices(Map<String, int> breakdown) {
    const eventOrder = [
      EventType.shopView,
      EventType.productView,
      EventType.offerView,
      EventType.offerClick,
      EventType.enquiry,
    ];
    const eventLabels = {
      EventType.shopView: 'Shop views',
      EventType.productView: 'Product views',
      EventType.offerView: 'Offer views',
      EventType.offerClick: 'Offer clicks',
      EventType.enquiry: 'Enquiries',
    };

    final colors = [
      Theme.of(context).colorScheme.primary,
      Theme.of(context).colorScheme.secondary,
      Theme.of(context).colorScheme.outline,
      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
    ];

    final sortedEntries = breakdown.entries.toList()
      ..sort((a, b) {
        final idxA = eventOrder.indexOf(a.key);
        final idxB = eventOrder.indexOf(b.key);
        if (idxA != -1 && idxB != -1) return idxA.compareTo(idxB);
        if (idxA != -1) return -1;
        if (idxB != -1) return 1;
        return b.value.compareTo(a.value);
      });

    final slices = <_PieSliceData>[];
    var colorIndex = 0;

    for (final entry in sortedEntries) {
      if (slices.length >= 4) break;
      slices.add(
        _PieSliceData(
          label: eventLabels[entry.key] ?? entry.key,
          value: entry.value,
          color: colors[colorIndex % colors.length],
          eventType: entry.key,
        ),
      );
      colorIndex++;
    }

    if (sortedEntries.length > 4) {
      int otherCount = 0;
      for (int i = 4; i < sortedEntries.length; i++) {
        otherCount += sortedEntries[i].value;
      }
      if (otherCount > 0) {
        slices.add(
          _PieSliceData(
            label: 'Other',
            value: otherCount,
            color: Theme.of(context).colorScheme.onSurface
                .withValues(alpha: 0.4),
            eventType: 'other',
          ),
        );
      }
    }

    return slices;
  }

  Widget _buildInteractivePieChart(List<_PieSliceData> slices) {
    return SizedBox(
      height: 220,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 50,
          sections: slices.asMap().entries.map((e) {
            final slice = e.value;
            final total = slices.fold(0, (sum, s) => sum + s.value);
            return PieChartSectionData(
              color: slice.color,
              value: slice.value.toDouble(),
              title: total > 0
                  ? '${((slice.value / total) * 100).round()}%'
                  : '',
              radius: 80,
              titleStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
                fontFamily: 'InstrumentSans',
              ),
              badgeWidget: slice.value == 0 ? null : null,
            );
          }).toList(),
          pieTouchData: PieTouchData(
            enabled: true,
            touchCallback: (event, response) {
              if (event is FlTapUpEvent &&
                  response?.touchedSection?.touchedSectionIndex != null) {
                final index = response!.touchedSection!.touchedSectionIndex!;
                if (index < slices.length &&
                    slices[index].eventType != 'other') {
                  _onTypeTapped(slices[index].eventType);
                }
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHourlyChartCard() {
    final hourly = _analyticsData!.hourlyActivity;

    if (hourly.every((e) => e == 0)) {
      return _emptyChartCard(
        'Busiest hours',
        'No activity yet. Views appear here when customers open your shop.',
      );
    }

    return _ChartCard(
      title: 'Busiest hours',
      caption: 'Tap an hour to see events at that time',
      isLoading: _isLoadingHour,
      child: _buildInteractiveHourlyChart(hourly),
    );
  }

  Widget _buildInteractiveHourlyChart(List<int> hourly) {
    final maxY = hourly.fold(0, (a, b) => a > b ? a : b);
    final maxYFinal = (maxY == 0) ? 10 : (maxY * 1.2).ceil();

    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxYFinal.toDouble(),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 6,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= 24) return const SizedBox();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '${value.toInt()}:00',
                      style: TextStyle(
                        fontSize: 9,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      value.toInt().toString(),
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => Theme.of(context).colorScheme.surface,
              tooltipBorderRadius: BorderRadius.circular(8),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                if (groupIndex >= 24) return null;
                return BarTooltipItem(
                  '${groupIndex}:00\n${hourly[groupIndex]} events',
                  TextStyle(
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                    fontFamily: 'InstrumentSans',
                    fontSize: 12,
                  ),
                );
              },
            ),
            touchCallback: (event, response) {
              if (event is FlTapUpEvent && response?.spot != null) {
                final hour = response!.spot!.touchedBarGroupIndex;
                if (hour < 24) {
                  _onHourTapped(hour);
                }
              }
            },
          ),
          barGroups: hourly.asMap().entries.map((e) {
            return BarChartGroupData(
              x: e.key,
              barRods: [
                BarChartRodData(
                  toY: e.value.toDouble(),
                  color: Theme.of(context).colorScheme.primary,
                  width: 10,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(2),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _emptyChartCard(String title, String message) {
    return _ChartCard(
      title: title,
      caption: '',
      child: Container(
        height: 220,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
          ),
        ),
        child: Center(
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
              fontFamily: 'InstrumentSans',
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Future<void> _onDayTapped(DateTime day) async {
    if (_isLoadingDay) return;
    setState(() => _isLoadingDay = true);

    final service = widget._drilldownService ?? AnalyticsDrilldownService();
    try {
      final events = await service.loadEventsForDay(day);
      if (!mounted) return;
      _showDrilldownSheet(
        title: 'Views on ${DateFormat('d MMM').format(day)}',
        count: events.length,
        events: events,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _isLoadingDay = false);
    }
  }

  Future<void> _onProductTapped(TopProduct product) async {
    if (_isLoadingProduct) return;
    setState(() => _isLoadingProduct = true);

    final service = widget._drilldownService ?? AnalyticsDrilldownService();
    try {
      final events = await service.loadEventsForProduct(product.productId);
      if (!mounted) return;
      _showDrilldownSheet(
        title: product.productName,
        count: events.length,
        events: events,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _isLoadingProduct = false);
    }
  }

  Future<void> _onTypeTapped(String eventType) async {
    if (_isLoadingType) return;
    setState(() => _isLoadingType = true);

    final service = widget._drilldownService ?? AnalyticsDrilldownService();
    try {
      final events = await service.loadEventsForType(eventType);
      if (!mounted) return;

      String title;
      switch (eventType) {
        case EventType.shopView:
          title = 'Shop views';
          break;
        case EventType.productView:
          title = 'Product views';
          break;
        case EventType.offerView:
          title = 'Offer views';
          break;
        case EventType.offerClick:
          title = 'Offer clicks';
          break;
        case EventType.enquiry:
          title = 'Enquiries';
          break;
        default:
          title = eventType;
      }

      _showDrilldownSheet(title: title, count: events.length, events: events);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _isLoadingType = false);
    }
  }

  Future<void> _onHourTapped(int hour) async {
    if (_isLoadingHour) return;
    setState(() => _isLoadingHour = true);

    final service = widget._drilldownService ?? AnalyticsDrilldownService();
    try {
      final events = await service.loadEventsForHour(hour);
      if (!mounted) return;
      _showDrilldownSheet(
        title: 'Views at ${hour.toString().padLeft(2, '0')}:00',
        count: events.length,
        events: events,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _isLoadingHour = false);
    }
  }

  void _showDrilldownSheet({
    required String title,
    required int count,
    required List<EventRow> events,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) =>
          _DrilldownSheet(title: title, count: count, events: events),
    );
  }
}

class _PieSliceData {
  const _PieSliceData({
    required this.label,
    required this.value,
    required this.color,
    required this.eventType,
  });

  final String label;
  final int value;
  final Color color;
  final String eventType;
}

class _LegendItem {
  const _LegendItem({
    required this.color,
    required this.label,
    required this.count,
  });

  final Color color;
  final String label;
  final int count;
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.title,
    required this.caption,
    required this.child,
    this.isLoading = false,
    this.showLegend = false,
    this.legendItems = const [],
  });

  final String title;
  final String caption;
  final Widget child;
  final bool isLoading;
  final bool showLegend;
  final List<_LegendItem> legendItems;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontFamily: 'Fraunces',
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).textTheme.titleMedium?.color,
                  ),
                ),
              ),
              if (isLoading)
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
            ],
          ),
          if (caption.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              caption,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).textTheme.bodySmall?.color,
                fontFamily: 'InstrumentSans',
              ),
            ),
          ],
          const SizedBox(height: 12),
          Stack(
            children: [
              child,
              if (isLoading)
                Container(
                  height: 220,
                  color: Theme.of(context).colorScheme.surface
                      .withValues(alpha: 0.5),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
          if (showLegend && legendItems.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: legendItems
                  .map((item) => _LegendChip(item: item))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({required this.item});

  final _LegendItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: item.color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          '${item.label} (${item.count})',
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).textTheme.bodySmall?.color,
            fontFamily: 'InstrumentSans',
          ),
        ),
      ],
    );
  }
}

class _DrilldownSheet extends StatelessWidget {
  const _DrilldownSheet({
    required this.title,
    required this.count,
    required this.events,
  });

  final String title;
  final int count;
  final List<EventRow> events;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxHeight = MediaQuery.of(context).size.height * 0.7;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFamily: 'Fraunces',
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '$count events',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.secondary,
              fontFamily: 'InstrumentSans',
            ),
          ),
          if (count > 100) ...[
            const SizedBox(height: 8),
            Text(
              'Showing the latest 100 events.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
                fontFamily: 'InstrumentSans',
              ),
            ),
          ],
          const SizedBox(height: 16),
          Flexible(
            child: events.isEmpty
                ? Center(
                    child: Text(
                      'No events for this selection.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                        fontFamily: 'InstrumentSans',
                      ),
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    itemCount: events.length,
                    separatorBuilder: (_, __) => Divider(
                      color: Theme.of(context).dividerTheme.color,
                      height: 1,
                    ),
                    itemBuilder: (context, index) {
                      final event = events[index];
                      return ListTile(
                        dense: true,
                        leading: _EventIcon(eventType: event.eventType),
                        title: Text(
                          event.eventLabel,
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'InstrumentSans',
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                        subtitle: event.productName != null
                            ? Text(
                                event.productName!,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'InstrumentSans',
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.color,
                                ),
                              )
                            : null,
                        trailing: Text(
                          DateFormat('HH:mm').format(event.localTime),
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'InstrumentSans',
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _EventIcon extends StatelessWidget {
  const _EventIcon({required this.eventType});

  final String eventType;

  @override
  Widget build(BuildContext context) {
    IconData icon;
    switch (eventType) {
      case EventType.shopView:
        icon = Icons.storefront_outlined;
        break;
      case EventType.productView:
        icon = Icons.visibility_outlined;
        break;
      case EventType.offerView:
        icon = Icons.local_offer_outlined;
        break;
      case EventType.offerClick:
        icon = Icons.touch_app_outlined;
        break;
      case EventType.enquiry:
        icon = Icons.chat_bubble_outline_rounded;
        break;
      default:
        icon = Icons.help_outline;
    }
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        size: 18,
        color: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w600,
              color: Theme.of(context).textTheme.headlineSmall?.color,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).textTheme.bodySmall?.color,
              fontFamily: 'InstrumentSans',
            ),
          ),
        ],
      ),
    );
  }
}
