import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_stats.freezed.dart';
part 'dashboard_stats.g.dart';

@freezed
class DashboardStats with _$DashboardStats {
  const factory DashboardStats({
    @Default(0) int totalProducts,
    @Default(0) int activeProducts,
    @Default(0) int totalClients,
    @Default(0) int activeClients,
    @Default(0) int totalUsers,
    @Default(0) int activeUsers,
    @Default(0) int totalSubscriptions,
    @Default(0) int activeSubscriptions,
    @Default(0.0) double monthlyRevenue,
    @Default(0.0) double revenueGrowth,
    @Default(0) int newClientsThisMonth,
    @Default(0) int newUsersThisMonth,
  }) = _DashboardStats;

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);
}

@freezed
class RecentActivity with _$RecentActivity {
  const factory RecentActivity({
    required String id,
    required String type,
    required String description,
    required DateTime timestamp,
    String? userId,
    String? userName,
    String? entityId,
    String? entityType,
  }) = _RecentActivity;

  factory RecentActivity.fromJson(Map<String, dynamic> json) =>
      _$RecentActivityFromJson(json);
}
