// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardStatsImpl _$$DashboardStatsImplFromJson(Map<String, dynamic> json) =>
    _$DashboardStatsImpl(
      totalProducts: (json['totalProducts'] as num?)?.toInt() ?? 0,
      activeProducts: (json['activeProducts'] as num?)?.toInt() ?? 0,
      totalClients: (json['totalClients'] as num?)?.toInt() ?? 0,
      activeClients: (json['activeClients'] as num?)?.toInt() ?? 0,
      totalUsers: (json['totalUsers'] as num?)?.toInt() ?? 0,
      activeUsers: (json['activeUsers'] as num?)?.toInt() ?? 0,
      totalSubscriptions: (json['totalSubscriptions'] as num?)?.toInt() ?? 0,
      activeSubscriptions: (json['activeSubscriptions'] as num?)?.toInt() ?? 0,
      monthlyRevenue: (json['monthlyRevenue'] as num?)?.toDouble() ?? 0.0,
      revenueGrowth: (json['revenueGrowth'] as num?)?.toDouble() ?? 0.0,
      newClientsThisMonth: (json['newClientsThisMonth'] as num?)?.toInt() ?? 0,
      newUsersThisMonth: (json['newUsersThisMonth'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DashboardStatsImplToJson(
  _$DashboardStatsImpl instance,
) => <String, dynamic>{
  'totalProducts': instance.totalProducts,
  'activeProducts': instance.activeProducts,
  'totalClients': instance.totalClients,
  'activeClients': instance.activeClients,
  'totalUsers': instance.totalUsers,
  'activeUsers': instance.activeUsers,
  'totalSubscriptions': instance.totalSubscriptions,
  'activeSubscriptions': instance.activeSubscriptions,
  'monthlyRevenue': instance.monthlyRevenue,
  'revenueGrowth': instance.revenueGrowth,
  'newClientsThisMonth': instance.newClientsThisMonth,
  'newUsersThisMonth': instance.newUsersThisMonth,
};

_$RecentActivityImpl _$$RecentActivityImplFromJson(Map<String, dynamic> json) =>
    _$RecentActivityImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      entityId: json['entityId'] as String?,
      entityType: json['entityType'] as String?,
    );

Map<String, dynamic> _$$RecentActivityImplToJson(
  _$RecentActivityImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'description': instance.description,
  'timestamp': instance.timestamp.toIso8601String(),
  'userId': instance.userId,
  'userName': instance.userName,
  'entityId': instance.entityId,
  'entityType': instance.entityType,
};
