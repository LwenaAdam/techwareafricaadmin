import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_model.freezed.dart';
part 'analytics_model.g.dart';

/// Time period for analytics data
enum AnalyticsPeriod { day, week, month, quarter, year }

/// Analytics data point for charts
@freezed
class AnalyticsDataPoint with _$AnalyticsDataPoint {
  const factory AnalyticsDataPoint({
    required DateTime date,
    required double value,
    String? label,
  }) = _AnalyticsDataPoint;

  factory AnalyticsDataPoint.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsDataPointFromJson(json);
}

/// Growth analytics model
@freezed
class GrowthAnalytics with _$GrowthAnalytics {
  const factory GrowthAnalytics({
    required List<AnalyticsDataPoint> clients,
    required List<AnalyticsDataPoint> users,
    required List<AnalyticsDataPoint> subscriptions,
    required double clientsGrowthPercent,
    required double usersGrowthPercent,
    required double subscriptionsGrowthPercent,
  }) = _GrowthAnalytics;

  factory GrowthAnalytics.fromJson(Map<String, dynamic> json) =>
      _$GrowthAnalyticsFromJson(json);
}

/// Usage analytics model
@freezed
class UsageAnalytics with _$UsageAnalytics {
  const factory UsageAnalytics({
    required List<AnalyticsDataPoint> apiCalls,
    required List<AnalyticsDataPoint> smsSent,
    required List<AnalyticsDataPoint> ordersProcessed,
    required List<AnalyticsDataPoint> storageUsed,
    required List<AnalyticsDataPoint> loginActivity,
    required int totalApiCalls,
    required int totalSmsSent,
    required int totalOrders,
    required double totalStorageGB,
    required int totalLogins,
  }) = _UsageAnalytics;

  factory UsageAnalytics.fromJson(Map<String, dynamic> json) =>
      _$UsageAnalyticsFromJson(json);
}

/// Revenue analytics model
@freezed
class RevenueAnalytics with _$RevenueAnalytics {
  const factory RevenueAnalytics({
    required List<AnalyticsDataPoint> revenue,
    required double totalRevenue,
    required double currentMonthRevenue,
    required double previousMonthRevenue,
    required double growthPercent,
    required Map<String, double> revenueByProduct,
    required Map<String, double> revenueByPlan,
  }) = _RevenueAnalytics;

  factory RevenueAnalytics.fromJson(Map<String, dynamic> json) =>
      _$RevenueAnalyticsFromJson(json);
}

/// Product usage breakdown
@freezed
class ProductUsageStats with _$ProductUsageStats {
  const factory ProductUsageStats({
    required String productId,
    required String productName,
    required int activeUsers,
    required int totalClients,
    required int activeSubscriptions,
    required double revenue,
    required List<AnalyticsDataPoint> usageOverTime,
  }) = _ProductUsageStats;

  factory ProductUsageStats.fromJson(Map<String, dynamic> json) =>
      _$ProductUsageStatsFromJson(json);
}

/// Complete analytics summary
@freezed
class AnalyticsSummary with _$AnalyticsSummary {
  const factory AnalyticsSummary({
    required GrowthAnalytics growth,
    required UsageAnalytics usage,
    required RevenueAnalytics revenue,
    required List<ProductUsageStats> productStats,
    required DateTime fromDate,
    required DateTime toDate,
    required AnalyticsPeriod period,
  }) = _AnalyticsSummary;

  factory AnalyticsSummary.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsSummaryFromJson(json);
}
