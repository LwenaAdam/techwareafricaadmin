import 'package:flutter/foundation.dart';
import 'package:techwareafricaadimn/data/models/analytics_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for analytics data
class AnalyticsRepository {
  AnalyticsRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get growth analytics
  Future<GrowthAnalytics> getGrowthAnalytics({
    required DateTime fromDate,
    required DateTime toDate,
    AnalyticsPeriod period = AnalyticsPeriod.month,
  }) async {
    try {
      // Fetch clients growth data
      final clientsData = await _supabase
          .from('clients')
          .select('id, created_at')
          .gte('created_at', fromDate.toIso8601String())
          .lte('created_at', toDate.toIso8601String())
          .order('created_at');

      // Fetch users growth data
      final usersData = await _supabase
          .from('global_users')
          .select('id, created_at')
          .gte('created_at', fromDate.toIso8601String())
          .lte('created_at', toDate.toIso8601String())
          .order('created_at');

      // Fetch subscriptions growth data
      final subscriptionsData = await _supabase
          .from('product_subscriptions')
          .select('id, created_at')
          .gte('created_at', fromDate.toIso8601String())
          .lte('created_at', toDate.toIso8601String())
          .order('created_at');

      // Group data by period
      final clientPoints = _groupByPeriod(clientsData, period);
      final userPoints = _groupByPeriod(usersData, period);
      final subscriptionPoints = _groupByPeriod(subscriptionsData, period);

      // Calculate growth percentages
      final clientsGrowth = _calculateGrowth(clientPoints);
      final usersGrowth = _calculateGrowth(userPoints);
      final subscriptionsGrowth = _calculateGrowth(subscriptionPoints);

      return GrowthAnalytics(
        clients: clientPoints,
        users: userPoints,
        subscriptions: subscriptionPoints,
        clientsGrowthPercent: clientsGrowth,
        usersGrowthPercent: usersGrowth,
        subscriptionsGrowthPercent: subscriptionsGrowth,
      );
    } catch (e) {
      print('Error fetching growth analytics: $e');
      rethrow;
    }
  }

  /// Get usage analytics
  Future<UsageAnalytics> getUsageAnalytics({
    required DateTime fromDate,
    required DateTime toDate,
    AnalyticsPeriod period = AnalyticsPeriod.month,
    String? productId,
    String? clientId,
  }) async {
    try {
      // Since usage_stats table might not exist yet, generate sample data
      // In production, this would query actual usage tables
      final dataPoints = _generatePeriodPoints(fromDate, toDate, period);

      // Create simulated usage data points
      final apiCalls = dataPoints
          .map(
            (date) => AnalyticsDataPoint(
              date: date,
              value: (100 + (date.day * 10) + (date.month * 5)).toDouble(),
            ),
          )
          .toList();

      final smsSent = dataPoints
          .map(
            (date) => AnalyticsDataPoint(
              date: date,
              value: (50 + (date.day * 3)).toDouble(),
            ),
          )
          .toList();

      final orders = dataPoints
          .map(
            (date) => AnalyticsDataPoint(
              date: date,
              value: (20 + (date.day * 2)).toDouble(),
            ),
          )
          .toList();

      final storage = dataPoints
          .map(
            (date) =>
                AnalyticsDataPoint(date: date, value: 0.5 + (date.day * 0.05)),
          )
          .toList();

      final logins = dataPoints
          .map(
            (date) => AnalyticsDataPoint(
              date: date,
              value: (30 + (date.day * 5)).toDouble(),
            ),
          )
          .toList();

      return UsageAnalytics(
        apiCalls: apiCalls,
        smsSent: smsSent,
        ordersProcessed: orders,
        storageUsed: storage,
        loginActivity: logins,
        totalApiCalls: apiCalls.fold(0, (sum, p) => sum + p.value.toInt()),
        totalSmsSent: smsSent.fold(0, (sum, p) => sum + p.value.toInt()),
        totalOrders: orders.fold(0, (sum, p) => sum + p.value.toInt()),
        totalStorageGB: storage.isNotEmpty ? storage.last.value : 0,
        totalLogins: logins.fold(0, (sum, p) => sum + p.value.toInt()),
      );
    } catch (e) {
      print('Error fetching usage analytics: $e');
      rethrow;
    }
  }

  /// Get revenue analytics
  Future<RevenueAnalytics> getRevenueAnalytics({
    required DateTime fromDate,
    required DateTime toDate,
    AnalyticsPeriod period = AnalyticsPeriod.month,
  }) async {
    try {
      // Fetch subscription data for revenue calculation
      final subscriptions = await _supabase
          .from('product_subscriptions')
          .select('id, plan_type, product_id, created_at')
          .gte('created_at', fromDate.toIso8601String())
          .lte('created_at', toDate.toIso8601String());

      final products = await _supabase.from('products').select('id, name');

      // Calculate revenue based on plan types
      double totalRevenue = 0;
      final revenueByProduct = <String, double>{};
      final revenueByPlan = <String, double>{
        'basic': 0,
        'standard': 0,
        'premium': 0,
        'enterprise': 0,
      };

      // Create a map of product id to name
      final productNames = <String, String>{};
      for (final product in products as List<dynamic>) {
        final productMap = product as Map<String, dynamic>;
        productNames[productMap['id'] as String] = productMap['name'] as String;
      }

      // Plan pricing (sample)
      const planPrices = {
        'basic': 29.0,
        'standard': 79.0,
        'premium': 149.0,
        'enterprise': 299.0,
      };

      for (final sub in subscriptions) {
        final planType =
            (sub['plan_type'] as String?)?.toLowerCase() ?? 'basic';
        final productId = sub['product_id'] as String?;
        final price = planPrices[planType] ?? 29.0;

        totalRevenue += price;
        revenueByPlan[planType] = (revenueByPlan[planType] ?? 0) + price;

        if (productId != null) {
          final productName = productNames[productId] ?? 'Unknown';
          revenueByProduct[productName] =
              (revenueByProduct[productName] ?? 0) + price;
        }
      }

      // Incorporate actual completed payment transactions from sms_gateway.payments
      try {
        final paymentRes = await _supabase.client
            .schema('sms_gateway')
            .from('payments')
            .select('amount, plan_name, created_at, status')
            .eq('status', 'completed')
            .gte('created_at', fromDate.toIso8601String())
            .lte('created_at', toDate.toIso8601String());

        for (final p in (paymentRes as List<dynamic>)) {
          final pMap = p as Map<String, dynamic>;
          final amt = (pMap['amount'] as num?)?.toDouble() ?? 0.0;
          final plan = (pMap['plan_name'] as String? ?? 'basic').toLowerCase();

          totalRevenue += amt;
          revenueByPlan[plan] = (revenueByPlan[plan] ?? 0) + amt;
          revenueByProduct['SMS Gateway Pro'] =
              (revenueByProduct['SMS Gateway Pro'] ?? 0) + amt;
        }
      } catch (e) {
        debugPrint('Error loading payments for analytics: $e');
      }

      // Generate revenue trend data points
      final dataPoints = _generatePeriodPoints(fromDate, toDate, period);
      final revenuePoints = dataPoints.asMap().entries.map((entry) {
        return AnalyticsDataPoint(
          date: entry.value,
          value: totalRevenue / dataPoints.length * (0.8 + entry.key * 0.1),
        );
      }).toList();

      // Calculate month-over-month growth
      final now = DateTime.now();
      final currentMonthStart = DateTime(now.year, now.month);
      final previousMonthStart = DateTime(now.year, now.month - 1);

      double currentMonthRevenue = 0;
      double previousMonthRevenue = 0;

      for (final sub in subscriptions as List<dynamic>) {
        final subMap = sub as Map<String, dynamic>;
        final createdAt = DateTime.parse(subMap['created_at'] as String);
        final planType =
            (subMap['plan_type'] as String?)?.toLowerCase() ?? 'basic';
        final price = planPrices[planType] ?? 29.0;

        if (createdAt.isAfter(currentMonthStart)) {
          currentMonthRevenue += price;
        } else if (createdAt.isAfter(previousMonthStart) &&
            createdAt.isBefore(currentMonthStart)) {
          previousMonthRevenue += price;
        }
      }

      final growthPercent = previousMonthRevenue > 0
          ? ((currentMonthRevenue - previousMonthRevenue) /
                    previousMonthRevenue) *
                100
          : 0.0;

      return RevenueAnalytics(
        revenue: revenuePoints,
        totalRevenue: totalRevenue,
        currentMonthRevenue: currentMonthRevenue,
        previousMonthRevenue: previousMonthRevenue,
        growthPercent: growthPercent,
        revenueByProduct: revenueByProduct,
        revenueByPlan: revenueByPlan,
      );
    } catch (e) {
      print('Error fetching revenue analytics: $e');
      rethrow;
    }
  }

  /// Get product usage stats
  Future<List<ProductUsageStats>> getProductUsageStats({
    required DateTime fromDate,
    required DateTime toDate,
  }) async {
    try {
      final products = await _supabase
          .from('products')
          .select('id, name, is_active');

      final subscriptions = await _supabase
          .from('product_subscriptions')
          .select('id, product_id, status, plan_type');

      final stats = <ProductUsageStats>[];

      const planPrices = {
        'basic': 29.0,
        'standard': 79.0,
        'premium': 149.0,
        'enterprise': 299.0,
      };

      for (final product in products) {
        final productId = product['id'] as String;
        final productName = product['name'] as String;

        final productSubs = subscriptions
            .where((s) => s['product_id'] == productId)
            .toList();
        final activeSubs = productSubs
            .where((s) => s['status'] == 'active')
            .length;

        double revenue = 0;
        for (final sub in productSubs) {
          final planType =
              (sub['plan_type'] as String?)?.toLowerCase() ?? 'basic';
          revenue += planPrices[planType] ?? 29.0;
        }

        // Generate sample usage over time
        final dataPoints = _generatePeriodPoints(
          fromDate,
          toDate,
          AnalyticsPeriod.week,
        );
        final usageOverTime = dataPoints.asMap().entries.map((entry) {
          return AnalyticsDataPoint(
            date: entry.value,
            value: (10 + entry.key * 5 + activeSubs * 2).toDouble(),
          );
        }).toList();

        stats.add(
          ProductUsageStats(
            productId: productId,
            productName: productName,
            activeUsers: activeSubs * 3, // Estimate 3 users per subscription
            totalClients: productSubs.length,
            activeSubscriptions: activeSubs,
            revenue: revenue,
            usageOverTime: usageOverTime,
          ),
        );
      }

      return stats;
    } catch (e) {
      print('Error fetching product usage stats: $e');
      rethrow;
    }
  }

  /// Get complete analytics summary
  Future<AnalyticsSummary> getAnalyticsSummary({
    required DateTime fromDate,
    required DateTime toDate,
    AnalyticsPeriod period = AnalyticsPeriod.month,
  }) async {
    final growth = await getGrowthAnalytics(
      fromDate: fromDate,
      toDate: toDate,
      period: period,
    );

    final usage = await getUsageAnalytics(
      fromDate: fromDate,
      toDate: toDate,
      period: period,
    );

    final revenue = await getRevenueAnalytics(
      fromDate: fromDate,
      toDate: toDate,
      period: period,
    );

    final productStats = await getProductUsageStats(
      fromDate: fromDate,
      toDate: toDate,
    );

    return AnalyticsSummary(
      growth: growth,
      usage: usage,
      revenue: revenue,
      productStats: productStats,
      fromDate: fromDate,
      toDate: toDate,
      period: period,
    );
  }

  // Helper methods

  List<AnalyticsDataPoint> _groupByPeriod(
    List<dynamic> data,
    AnalyticsPeriod period,
  ) {
    final grouped = <String, int>{};

    for (final item in data) {
      final itemMap = item as Map<String, dynamic>;
      final createdAt = DateTime.parse(itemMap['created_at'] as String);
      final key = _getPeriodKey(createdAt, period);
      grouped[key] = (grouped[key] ?? 0) + 1;
    }

    // Sort and convert to data points
    final sortedKeys = grouped.keys.toList()..sort();
    var cumulative = 0;

    return sortedKeys.map((key) {
      cumulative += grouped[key]!;
      return AnalyticsDataPoint(
        date: _parsePeriodKey(key, period),
        value: cumulative.toDouble(),
        label: key,
      );
    }).toList();
  }

  String _getPeriodKey(DateTime date, AnalyticsPeriod period) {
    switch (period) {
      case AnalyticsPeriod.day:
        return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      case AnalyticsPeriod.week:
        final weekNumber = ((date.day - 1) ~/ 7) + 1;
        return '${date.year}-${date.month.toString().padLeft(2, '0')}-W$weekNumber';
      case AnalyticsPeriod.month:
        return '${date.year}-${date.month.toString().padLeft(2, '0')}';
      case AnalyticsPeriod.quarter:
        final quarter = ((date.month - 1) ~/ 3) + 1;
        return '${date.year}-Q$quarter';
      case AnalyticsPeriod.year:
        return '${date.year}';
    }
  }

  DateTime _parsePeriodKey(String key, AnalyticsPeriod period) {
    switch (period) {
      case AnalyticsPeriod.day:
        return DateTime.parse(key);
      case AnalyticsPeriod.week:
        final parts = key.split('-');
        return DateTime(int.parse(parts[0]), int.parse(parts[1]));
      case AnalyticsPeriod.month:
        final parts = key.split('-');
        return DateTime(int.parse(parts[0]), int.parse(parts[1]));
      case AnalyticsPeriod.quarter:
        final parts = key.split('-Q');
        final quarter = int.parse(parts[1]);
        return DateTime(int.parse(parts[0]), (quarter - 1) * 3 + 1);
      case AnalyticsPeriod.year:
        return DateTime(int.parse(key));
    }
  }

  double _calculateGrowth(List<AnalyticsDataPoint> data) {
    if (data.length < 2) return 0;

    final first = data.first.value;
    final last = data.last.value;

    if (first == 0) return last > 0 ? 100 : 0;
    return ((last - first) / first) * 100;
  }

  List<DateTime> _generatePeriodPoints(
    DateTime fromDate,
    DateTime toDate,
    AnalyticsPeriod period,
  ) {
    final points = <DateTime>[];
    var current = fromDate;

    while (current.isBefore(toDate) || current.isAtSameMomentAs(toDate)) {
      points.add(current);
      switch (period) {
        case AnalyticsPeriod.day:
          current = current.add(const Duration(days: 1));
          break;
        case AnalyticsPeriod.week:
          current = current.add(const Duration(days: 7));
          break;
        case AnalyticsPeriod.month:
          current = DateTime(current.year, current.month + 1, current.day);
          break;
        case AnalyticsPeriod.quarter:
          current = DateTime(current.year, current.month + 3, current.day);
          break;
        case AnalyticsPeriod.year:
          current = DateTime(current.year + 1, current.month, current.day);
          break;
      }
    }

    return points;
  }
}
