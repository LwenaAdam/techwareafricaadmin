import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/dashboard_stats.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for dashboard data
class DashboardRepository {
  DashboardRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get dashboard statistics
  Future<DashboardStats> getStats() async {
    // In production, this would be an RPC call or aggregated query
    // For now, return mock data
    try {
      // Example: Get counts from different tables
      final productsResponse = await _supabase
          .from('products')
          .select('id, is_active')
          .count(CountOption.exact);

      final clientsResponse = await _supabase
          .from('clients')
          .select('id, is_active')
          .count(CountOption.exact);

      final usersResponse = await _supabase
          .from('global_users')
          .select('id, is_active')
          .count(CountOption.exact);

      final subscriptionsResponse = await _supabase
          .from('product_subscriptions')
          .select('id, status')
          .count(CountOption.exact);

      return DashboardStats(
        totalProducts: productsResponse.count,
        totalClients: clientsResponse.count,
        totalUsers: usersResponse.count,
        totalSubscriptions: subscriptionsResponse.count,
      );
    } catch (e) {
      // Return mock data if tables don't exist yet
      return const DashboardStats(
        totalProducts: 5,
        activeProducts: 4,
        totalClients: 25,
        activeClients: 22,
        totalUsers: 150,
        activeUsers: 130,
        totalSubscriptions: 45,
        activeSubscriptions: 40,
        monthlyRevenue: 15000000,
        revenueGrowth: 12.5,
        newClientsThisMonth: 5,
        newUsersThisMonth: 15,
      );
    }
  }

  /// Get recent activity
  Future<List<RecentActivity>> getRecentActivity({int limit = 10}) async {
    try {
      final response = await _supabase
          .from('audit_logs')
          .select()
          .order('timestamp', ascending: false)
          .limit(limit);

      return (response as List)
          .map((e) => RecentActivity.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Return mock data if table doesn't exist yet
      return [
        RecentActivity(
          id: '1',
          type: 'client_created',
          description: 'New client "ABC Corp" was created',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          userName: 'Admin',
        ),
        RecentActivity(
          id: '2',
          type: 'user_login',
          description: 'User logged in successfully',
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          userName: 'John Doe',
        ),
        RecentActivity(
          id: '3',
          type: 'subscription_renewed',
          description: 'Subscription renewed for "XYZ Ltd"',
          timestamp: DateTime.now().subtract(const Duration(hours: 5)),
          userName: 'System',
        ),
        RecentActivity(
          id: '4',
          type: 'product_activated',
          description: 'Product "SmartMenu" was activated',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          userName: 'Admin',
        ),
      ];
    }
  }
}
