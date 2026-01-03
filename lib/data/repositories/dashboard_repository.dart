import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/dashboard_stats.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for dashboard data
class DashboardRepository {
  DashboardRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get dashboard statistics from Supabase
  Future<DashboardStats> getStats() async {
    try {
      // Get total and active products
      final productsAll = await _supabase
          .from('products')
          .select('id, is_active')
          .count(CountOption.exact);

      final productsActive = await _supabase
          .from('products')
          .select('id')
          .eq('is_active', true)
          .count(CountOption.exact);

      // Get total and active clients
      final clientsAll = await _supabase
          .from('clients')
          .select('id, is_active')
          .count(CountOption.exact);

      final clientsActive = await _supabase
          .from('clients')
          .select('id')
          .eq('is_active', true)
          .count(CountOption.exact);

      // Get total and active users
      final usersAll = await _supabase
          .from('global_users')
          .select('id')
          .count(CountOption.exact);

      // Get active subscriptions
      final subscriptionsActive = await _supabase
          .from('product_subscriptions')
          .select('id')
          .eq('status', 'active')
          .count(CountOption.exact);

      final subscriptionsAll = await _supabase
          .from('product_subscriptions')
          .select('id')
          .count(CountOption.exact);

      // Get new clients this month
      final now = DateTime.now();
      final startOfMonth = DateTime(
        now.year,
        now.month,
        1,
      ).toUtc().toIso8601String();

      final newClientsMonth = await _supabase
          .from('clients')
          .select('id')
          .gte('created_at', startOfMonth)
          .count(CountOption.exact);

      // Get new users this month
      final newUsersMonth = await _supabase
          .from('global_users')
          .select('id')
          .gte('created_at', startOfMonth)
          .count(CountOption.exact);

      return DashboardStats(
        totalProducts: productsAll.count,
        activeProducts: productsActive.count,
        totalClients: clientsAll.count,
        activeClients: clientsActive.count,
        totalUsers: usersAll.count,
        activeUsers: usersAll.count,
        totalSubscriptions: subscriptionsAll.count,
        activeSubscriptions: subscriptionsActive.count,
        monthlyRevenue: 0, // Will be calculated from actual transaction data
        revenueGrowth: 0,
        newClientsThisMonth: newClientsMonth.count,
        newUsersThisMonth: newUsersMonth.count,
      );
    } catch (e) {
      print('Error fetching dashboard stats: $e');
      rethrow;
    }
  }

  /// Get recent activity from audit logs
  Future<List<RecentActivity>> getRecentActivity({int limit = 10}) async {
    try {
      // Access Supabase client directly to specify schema
      final response = await _supabase.client
          .schema('sms_gateway')
          .from('audit_logs')
          .select()
          .order('created_at', ascending: false)
          .limit(limit);

      if (response.isEmpty) {
        // If no audit logs, return empty list
        return [];
      }

      return (response as List).map((e) {
        final json = e as Map<String, dynamic>;
        return RecentActivity(
          id: json['id'] as String? ?? '',
          type: json['action'] as String? ?? 'unknown',
          description:
              '${json['action'] ?? 'Unknown'} on ${json['table_name'] ?? 'record'}',
          timestamp: json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String).toLocal()
              : DateTime.now(),
          userId: json['user_id'] as String?,
          entityId: json['record_id'] as String?,
          entityType: json['table_name'] as String?,
        );
      }).toList();
    } catch (e) {
      print('Error fetching recent activity: $e');
      // Return empty list instead of crashing
      return [];
    }
  }
}
