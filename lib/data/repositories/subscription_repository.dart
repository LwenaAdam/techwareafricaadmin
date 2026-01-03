import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/subscription_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for subscriptions
class SubscriptionRepository {
  SubscriptionRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get all subscriptions
  Future<List<SubscriptionModel>> getSubscriptions({
    String? status,
    bool onlyActive = false,
  }) async {
    try {
      var query = _supabase.from('product_subscriptions').select();

      if (onlyActive || status != null) {
        query = query.eq('status', status ?? 'active');
      }

      final response = await query.order('created_at', ascending: false);

      return (response as List)
          .map((e) => SubscriptionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching subscriptions: $e');
      rethrow;
    }
  }

  /// Get subscriptions for a client
  Future<List<SubscriptionModel>> getClientSubscriptions(
    String clientId,
  ) async {
    try {
      final response = await _supabase
          .from('product_subscriptions')
          .select()
          .eq('client_id', clientId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => SubscriptionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching client subscriptions: $e');
      rethrow;
    }
  }

  /// Get subscription by ID
  Future<SubscriptionModel> getSubscription(String id) async {
    try {
      final response = await _supabase
          .from('product_subscriptions')
          .select()
          .eq('id', id)
          .single();

      return SubscriptionModel.fromJson(response);
    } catch (e) {
      print('Error fetching subscription: $e');
      rethrow;
    }
  }

  /// Get active subscriptions count
  Future<int> getActiveSubscriptionsCount() async {
    try {
      final response = await _supabase
          .from('product_subscriptions')
          .select('id')
          .eq('status', 'active')
          .count(CountOption.exact);
      return response.count;
    } catch (e) {
      print('Error counting subscriptions: $e');
      rethrow;
    }
  }
}
