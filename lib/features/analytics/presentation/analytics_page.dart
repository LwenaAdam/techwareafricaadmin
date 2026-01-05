import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/widgets/cards.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/data/models/analytics_model.dart';
import 'package:techwareafricaadimn/state/analytics_provider.dart';

/// Analytics page with charts and insights
class AnalyticsPage extends ConsumerStatefulWidget {
  const AnalyticsPage({super.key});

  @override
  ConsumerState<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends ConsumerState<AnalyticsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  AnalyticsPeriod _selectedPeriod = AnalyticsPeriod.month;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final analyticsAsync = ref.watch(analyticsNotifierProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            PageHeader(
              title: 'Analytics',
              subtitle: 'View detailed reports and insights',
              breadcrumbs: const ['Dashboard', 'Analytics'],
              actions: [
                // Period selector
                SegmentedButton<AnalyticsPeriod>(
                  selected: {_selectedPeriod},
                  onSelectionChanged: (selection) {
                    setState(() {
                      _selectedPeriod = selection.first;
                    });
                    ref
                        .read(analyticsNotifierProvider.notifier)
                        .setPeriod(selection.first);
                  },
                  segments: const [
                    ButtonSegment(
                      value: AnalyticsPeriod.week,
                      label: Text('Week'),
                    ),
                    ButtonSegment(
                      value: AnalyticsPeriod.month,
                      label: Text('Month'),
                    ),
                    ButtonSegment(
                      value: AnalyticsPeriod.quarter,
                      label: Text('Quarter'),
                    ),
                    ButtonSegment(
                      value: AnalyticsPeriod.year,
                      label: Text('Year'),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                OutlinedButton.icon(
                  onPressed: () =>
                      ref.read(analyticsNotifierProvider.notifier).refresh(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () => _showExportDialog(context),
                  icon: const Icon(Icons.download),
                  label: const Text('Export Report'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Tab bar
            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Growth', icon: Icon(Icons.trending_up)),
                Tab(text: 'Usage', icon: Icon(Icons.bar_chart)),
                Tab(text: 'Revenue', icon: Icon(Icons.attach_money)),
              ],
            ),
            const SizedBox(height: 24),

            // Content
            Expanded(
              child: analyticsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text('Error loading analytics: $error'),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () => ref
                            .read(analyticsNotifierProvider.notifier)
                            .refresh(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                data: (summary) => TabBarView(
                  controller: _tabController,
                  children: [
                    _GrowthTab(growth: summary.growth),
                    _UsageTab(usage: summary.usage),
                    _RevenueTab(
                      revenue: summary.revenue,
                      productStats: summary.productStats,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showExportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Report'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.table_chart),
              title: const Text('Export as CSV'),
              subtitle: const Text('Download raw data as spreadsheet'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Exporting CSV...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf),
              title: const Text('Export as PDF'),
              subtitle: const Text('Download formatted report'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Exporting PDF...')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

/// Growth analytics tab
class _GrowthTab extends StatelessWidget {
  final GrowthAnalytics growth;

  const _GrowthTab({required this.growth});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Growth summary cards
          Row(
            children: [
              Expanded(
                child: _GrowthCard(
                  title: 'Clients Growth',
                  value: '${growth.clientsGrowthPercent.toStringAsFixed(1)}%',
                  icon: Icons.people_outline,
                  color: AppColors.primary,
                  isPositive: growth.clientsGrowthPercent >= 0,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _GrowthCard(
                  title: 'Users Growth',
                  value: '${growth.usersGrowthPercent.toStringAsFixed(1)}%',
                  icon: Icons.person_outline,
                  color: AppColors.accent,
                  isPositive: growth.usersGrowthPercent >= 0,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _GrowthCard(
                  title: 'Subscriptions Growth',
                  value:
                      '${growth.subscriptionsGrowthPercent.toStringAsFixed(1)}%',
                  icon: Icons.subscriptions_outlined,
                  color: Colors.green,
                  isPositive: growth.subscriptionsGrowthPercent >= 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Growth chart
          InfoCard(
            title: 'Growth Over Time',
            icon: Icons.show_chart,
            child: SizedBox(
              height: 350,
              child: _GrowthLineChart(growth: growth),
            ),
          ),
        ],
      ),
    );
  }
}

/// Growth summary card
class _GrowthCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool isPositive;

  const _GrowthCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color),
                ),
                const Spacer(),
                Icon(
                  isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                  color: isPositive ? Colors.green : Colors.red,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isPositive ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Growth line chart
class _GrowthLineChart extends StatelessWidget {
  final GrowthAnalytics growth;

  const _GrowthLineChart({required this.growth});

  @override
  Widget build(BuildContext context) {
    if (growth.clients.isEmpty &&
        growth.users.isEmpty &&
        growth.subscriptions.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerColor.withOpacity(0.3),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < growth.clients.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        growth.clients[index].label ?? '',
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 32,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            _createLineData(growth.clients, AppColors.primary, 'Clients'),
            _createLineData(growth.users, AppColors.accent, 'Users'),
            _createLineData(
              growth.subscriptions,
              Colors.green,
              'Subscriptions',
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  final labels = ['Clients', 'Users', 'Subscriptions'];
                  return LineTooltipItem(
                    '${labels[spot.barIndex]}: ${spot.y.toInt()}',
                    TextStyle(color: spot.bar.color),
                  );
                }).toList();
              },
            ),
          ),
        ),
      ),
    );
  }

  LineChartBarData _createLineData(
    List<AnalyticsDataPoint> data,
    Color color,
    String label,
  ) {
    return LineChartBarData(
      spots: data
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.value))
          .toList(),
      isCurved: true,
      color: color,
      barWidth: 3,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
          radius: 4,
          color: color,
          strokeWidth: 2,
          strokeColor: Colors.white,
        ),
      ),
      belowBarData: BarAreaData(show: true, color: color.withOpacity(0.1)),
    );
  }
}

/// Usage analytics tab
class _UsageTab extends StatelessWidget {
  final UsageAnalytics usage;

  const _UsageTab({required this.usage});

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat.compact();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Usage summary cards
          Row(
            children: [
              Expanded(
                child: _UsageCard(
                  title: 'API Calls',
                  value: numberFormat.format(usage.totalApiCalls),
                  icon: Icons.api,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _UsageCard(
                  title: 'SMS Sent',
                  value: numberFormat.format(usage.totalSmsSent),
                  icon: Icons.sms,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _UsageCard(
                  title: 'Orders',
                  value: numberFormat.format(usage.totalOrders),
                  icon: Icons.shopping_cart,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _UsageCard(
                  title: 'Storage',
                  value: '${usage.totalStorageGB.toStringAsFixed(1)} GB',
                  icon: Icons.storage,
                  color: Colors.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Usage bar chart
          InfoCard(
            title: 'Usage Over Time',
            icon: Icons.bar_chart,
            child: SizedBox(height: 350, child: _UsageBarChart(usage: usage)),
          ),
          const SizedBox(height: 24),

          // Login activity chart
          InfoCard(
            title: 'Login Activity',
            icon: Icons.login,
            child: SizedBox(
              height: 250,
              child: _LoginActivityChart(loginData: usage.loginActivity),
            ),
          ),
        ],
      ),
    );
  }
}

/// Usage summary card
class _UsageCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _UsageCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Usage bar chart
class _UsageBarChart extends StatelessWidget {
  final UsageAnalytics usage;

  const _UsageBarChart({required this.usage});

  @override
  Widget build(BuildContext context) {
    if (usage.apiCalls.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: BarChart(
        BarChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 100,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerColor.withOpacity(0.3),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 &&
                      index < usage.apiCalls.length &&
                      index % 2 == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        DateFormat('M/d').format(usage.apiCalls[index].date),
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 32,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 50,
                getTitlesWidget: (value, meta) => Text(
                  NumberFormat.compact().format(value),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: usage.apiCalls.asMap().entries.map((entry) {
            return BarChartGroupData(
              x: entry.key,
              barRods: [
                BarChartRodData(
                  toY: entry.value.value,
                  color: AppColors.primary,
                  width: 12,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ],
            );
          }).toList(),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  '${NumberFormat.compact().format(rod.toY)} calls',
                  const TextStyle(color: Colors.white),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Login activity chart
class _LoginActivityChart extends StatelessWidget {
  final List<AnalyticsDataPoint> loginData;

  const _LoginActivityChart({required this.loginData});

  @override
  Widget build(BuildContext context) {
    if (loginData.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerColor.withOpacity(0.3),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 &&
                      index < loginData.length &&
                      index % 3 == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        DateFormat('M/d').format(loginData[index].date),
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 32,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: loginData
                  .asMap()
                  .entries
                  .map((e) => FlSpot(e.key.toDouble(), e.value.value))
                  .toList(),
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Revenue analytics tab
class _RevenueTab extends StatelessWidget {
  final RevenueAnalytics revenue;
  final List<ProductUsageStats> productStats;

  const _RevenueTab({required this.revenue, required this.productStats});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$');

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Revenue summary cards
          Row(
            children: [
              Expanded(
                child: _RevenueCard(
                  title: 'Total Revenue',
                  value: currencyFormat.format(revenue.totalRevenue),
                  icon: Icons.attach_money,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _RevenueCard(
                  title: 'This Month',
                  value: currencyFormat.format(revenue.currentMonthRevenue),
                  icon: Icons.calendar_today,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _GrowthCard(
                  title: 'Revenue Growth',
                  value: '${revenue.growthPercent.toStringAsFixed(1)}%',
                  icon: Icons.trending_up,
                  color: AppColors.accent,
                  isPositive: revenue.growthPercent >= 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Revenue charts row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Revenue trend chart
              Expanded(
                flex: 2,
                child: InfoCard(
                  title: 'Revenue Trend',
                  icon: Icons.show_chart,
                  child: SizedBox(
                    height: 300,
                    child: _RevenueLineChart(revenueData: revenue.revenue),
                  ),
                ),
              ),
              const SizedBox(width: 24),

              // Revenue by plan pie chart
              Expanded(
                child: InfoCard(
                  title: 'Revenue by Plan',
                  icon: Icons.pie_chart,
                  child: SizedBox(
                    height: 300,
                    child: _RevenuePieChart(
                      revenueByPlan: revenue.revenueByPlan,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Product revenue breakdown
          InfoCard(
            title: 'Revenue by Product',
            icon: Icons.inventory_2,
            child: Column(
              children: productStats.map((product) {
                return _ProductRevenueRow(product: product);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Revenue summary card
class _RevenueCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _RevenueCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Revenue line chart
class _RevenueLineChart extends StatelessWidget {
  final List<AnalyticsDataPoint> revenueData;

  const _RevenueLineChart({required this.revenueData});

  @override
  Widget build(BuildContext context) {
    if (revenueData.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Theme.of(context).dividerColor.withOpacity(0.3),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < revenueData.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        DateFormat('MMM').format(revenueData[index].date),
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 32,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 50,
                getTitlesWidget: (value, meta) => Text(
                  '\$${NumberFormat.compact().format(value)}',
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: revenueData
                  .asMap()
                  .entries
                  .map((e) => FlSpot(e.key.toDouble(), e.value.value))
                  .toList(),
              isCurved: true,
              color: Colors.green,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) =>
                    FlDotCirclePainter(
                      radius: 4,
                      color: Colors.green,
                      strokeWidth: 2,
                      strokeColor: Colors.white,
                    ),
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.green.withOpacity(0.3),
                    Colors.green.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Revenue pie chart by plan
class _RevenuePieChart extends StatelessWidget {
  final Map<String, double> revenueByPlan;

  const _RevenuePieChart({required this.revenueByPlan});

  @override
  Widget build(BuildContext context) {
    final total = revenueByPlan.values.fold(0.0, (sum, v) => sum + v);
    if (total == 0) {
      return const Center(child: Text('No data available'));
    }

    final colors = [Colors.blue, AppColors.accent, Colors.green, Colors.purple];

    final entries = revenueByPlan.entries.where((e) => e.value > 0).toList();

    return Column(
      children: [
        Expanded(
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: entries.asMap().entries.map((entry) {
                final percent = (entry.value.value / total) * 100;
                return PieChartSectionData(
                  value: entry.value.value,
                  title: '${percent.toStringAsFixed(0)}%',
                  color: colors[entry.key % colors.length],
                  radius: 60,
                  titleStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: entries.asMap().entries.map((entry) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: colors[entry.key % colors.length],
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  entry.value.key.toUpperCase(),
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}

/// Product revenue row
class _ProductRevenueRow extends StatelessWidget {
  final ProductUsageStats product;

  const _ProductRevenueRow({required this.product});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(
                Icons.inventory_2,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.productName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  '${product.activeSubscriptions} active subscriptions • ${product.activeUsers} users',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          Text(
            currencyFormat.format(product.revenue),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
