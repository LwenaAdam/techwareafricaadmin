// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalyticsDataPointImpl _$$AnalyticsDataPointImplFromJson(
  Map<String, dynamic> json,
) => _$AnalyticsDataPointImpl(
  date: DateTime.parse(json['date'] as String),
  value: (json['value'] as num).toDouble(),
  label: json['label'] as String?,
);

Map<String, dynamic> _$$AnalyticsDataPointImplToJson(
  _$AnalyticsDataPointImpl instance,
) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'value': instance.value,
  'label': instance.label,
};

_$GrowthAnalyticsImpl _$$GrowthAnalyticsImplFromJson(
  Map<String, dynamic> json,
) => _$GrowthAnalyticsImpl(
  clients: (json['clients'] as List<dynamic>)
      .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
  users: (json['users'] as List<dynamic>)
      .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
  subscriptions: (json['subscriptions'] as List<dynamic>)
      .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
  clientsGrowthPercent: (json['clientsGrowthPercent'] as num).toDouble(),
  usersGrowthPercent: (json['usersGrowthPercent'] as num).toDouble(),
  subscriptionsGrowthPercent: (json['subscriptionsGrowthPercent'] as num)
      .toDouble(),
);

Map<String, dynamic> _$$GrowthAnalyticsImplToJson(
  _$GrowthAnalyticsImpl instance,
) => <String, dynamic>{
  'clients': instance.clients,
  'users': instance.users,
  'subscriptions': instance.subscriptions,
  'clientsGrowthPercent': instance.clientsGrowthPercent,
  'usersGrowthPercent': instance.usersGrowthPercent,
  'subscriptionsGrowthPercent': instance.subscriptionsGrowthPercent,
};

_$UsageAnalyticsImpl _$$UsageAnalyticsImplFromJson(Map<String, dynamic> json) =>
    _$UsageAnalyticsImpl(
      apiCalls: (json['apiCalls'] as List<dynamic>)
          .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      smsSent: (json['smsSent'] as List<dynamic>)
          .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      ordersProcessed: (json['ordersProcessed'] as List<dynamic>)
          .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      storageUsed: (json['storageUsed'] as List<dynamic>)
          .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      loginActivity: (json['loginActivity'] as List<dynamic>)
          .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalApiCalls: (json['totalApiCalls'] as num).toInt(),
      totalSmsSent: (json['totalSmsSent'] as num).toInt(),
      totalOrders: (json['totalOrders'] as num).toInt(),
      totalStorageGB: (json['totalStorageGB'] as num).toDouble(),
      totalLogins: (json['totalLogins'] as num).toInt(),
    );

Map<String, dynamic> _$$UsageAnalyticsImplToJson(
  _$UsageAnalyticsImpl instance,
) => <String, dynamic>{
  'apiCalls': instance.apiCalls,
  'smsSent': instance.smsSent,
  'ordersProcessed': instance.ordersProcessed,
  'storageUsed': instance.storageUsed,
  'loginActivity': instance.loginActivity,
  'totalApiCalls': instance.totalApiCalls,
  'totalSmsSent': instance.totalSmsSent,
  'totalOrders': instance.totalOrders,
  'totalStorageGB': instance.totalStorageGB,
  'totalLogins': instance.totalLogins,
};

_$RevenueAnalyticsImpl _$$RevenueAnalyticsImplFromJson(
  Map<String, dynamic> json,
) => _$RevenueAnalyticsImpl(
  revenue: (json['revenue'] as List<dynamic>)
      .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalRevenue: (json['totalRevenue'] as num).toDouble(),
  currentMonthRevenue: (json['currentMonthRevenue'] as num).toDouble(),
  previousMonthRevenue: (json['previousMonthRevenue'] as num).toDouble(),
  growthPercent: (json['growthPercent'] as num).toDouble(),
  revenueByProduct: (json['revenueByProduct'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  revenueByPlan: (json['revenueByPlan'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
);

Map<String, dynamic> _$$RevenueAnalyticsImplToJson(
  _$RevenueAnalyticsImpl instance,
) => <String, dynamic>{
  'revenue': instance.revenue,
  'totalRevenue': instance.totalRevenue,
  'currentMonthRevenue': instance.currentMonthRevenue,
  'previousMonthRevenue': instance.previousMonthRevenue,
  'growthPercent': instance.growthPercent,
  'revenueByProduct': instance.revenueByProduct,
  'revenueByPlan': instance.revenueByPlan,
};

_$ProductUsageStatsImpl _$$ProductUsageStatsImplFromJson(
  Map<String, dynamic> json,
) => _$ProductUsageStatsImpl(
  productId: json['productId'] as String,
  productName: json['productName'] as String,
  activeUsers: (json['activeUsers'] as num).toInt(),
  totalClients: (json['totalClients'] as num).toInt(),
  activeSubscriptions: (json['activeSubscriptions'] as num).toInt(),
  revenue: (json['revenue'] as num).toDouble(),
  usageOverTime: (json['usageOverTime'] as List<dynamic>)
      .map((e) => AnalyticsDataPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$ProductUsageStatsImplToJson(
  _$ProductUsageStatsImpl instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'productName': instance.productName,
  'activeUsers': instance.activeUsers,
  'totalClients': instance.totalClients,
  'activeSubscriptions': instance.activeSubscriptions,
  'revenue': instance.revenue,
  'usageOverTime': instance.usageOverTime,
};

_$AnalyticsSummaryImpl _$$AnalyticsSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$AnalyticsSummaryImpl(
  growth: GrowthAnalytics.fromJson(json['growth'] as Map<String, dynamic>),
  usage: UsageAnalytics.fromJson(json['usage'] as Map<String, dynamic>),
  revenue: RevenueAnalytics.fromJson(json['revenue'] as Map<String, dynamic>),
  productStats: (json['productStats'] as List<dynamic>)
      .map((e) => ProductUsageStats.fromJson(e as Map<String, dynamic>))
      .toList(),
  fromDate: DateTime.parse(json['fromDate'] as String),
  toDate: DateTime.parse(json['toDate'] as String),
  period: $enumDecode(_$AnalyticsPeriodEnumMap, json['period']),
);

Map<String, dynamic> _$$AnalyticsSummaryImplToJson(
  _$AnalyticsSummaryImpl instance,
) => <String, dynamic>{
  'growth': instance.growth,
  'usage': instance.usage,
  'revenue': instance.revenue,
  'productStats': instance.productStats,
  'fromDate': instance.fromDate.toIso8601String(),
  'toDate': instance.toDate.toIso8601String(),
  'period': _$AnalyticsPeriodEnumMap[instance.period]!,
};

const _$AnalyticsPeriodEnumMap = {
  AnalyticsPeriod.day: 'day',
  AnalyticsPeriod.week: 'week',
  AnalyticsPeriod.month: 'month',
  AnalyticsPeriod.quarter: 'quarter',
  AnalyticsPeriod.year: 'year',
};
