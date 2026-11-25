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

  /// Get subscriptions for a product
  Future<List<SubscriptionModel>> getProductSubscriptions(
    String productId,
  ) async {
    try {
      final response = await _supabase
          .from('product_subscriptions')
          .select()
          .eq('product_id', productId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => SubscriptionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching product subscriptions: $e');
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

  /// Get expiring subscriptions (within days)
  Future<List<SubscriptionModel>> getExpiringSubscriptions({
    int withinDays = 30,
  }) async {
    try {
      final now = DateTime.now();
      final expiryThreshold = now.add(Duration(days: withinDays));

      final response = await _supabase
          .from('product_subscriptions')
          .select()
          .eq('status', 'active')
          .lte('expires_at', expiryThreshold.toIso8601String())
          .gte('expires_at', now.toIso8601String())
          .order('expires_at');

      return (response as List)
          .map((e) => SubscriptionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching expiring subscriptions: $e');
      rethrow;
    }
  }

  /// Create a new subscription
  Future<SubscriptionModel> createSubscription({
    required String productId,
    required String clientId,
    required String tenantId,
    required String planType,
    required DateTime expiresAt,
    String status = 'active',
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _supabase
          .from('product_subscriptions')
          .insert({
            'product_id': productId,
            'client_id': clientId,
            'tenant_id': tenantId,
            'plan_type': planType,
            'status': status,
            'started_at': DateTime.now().toIso8601String(),
            'expires_at': expiresAt.toIso8601String(),
            'metadata': metadata ?? {},
          })
          .select()
          .single();

      return SubscriptionModel.fromJson(response);
    } catch (e) {
      print('Error creating subscription: $e');
      rethrow;
    }
  }

  /// Update subscription
  Future<SubscriptionModel> updateSubscription({
    required String id,
    String? planType,
    String? status,
    DateTime? expiresAt,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final updates = <String, dynamic>{
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (planType != null) updates['plan_type'] = planType;
      if (status != null) updates['status'] = status;
      if (expiresAt != null) {
        updates['expires_at'] = expiresAt.toIso8601String();
      }
      if (metadata != null) updates['metadata'] = metadata;

      final response = await _supabase
          .from('product_subscriptions')
          .update(updates)
          .eq('id', id)
          .select()
          .single();

      return SubscriptionModel.fromJson(response);
    } catch (e) {
      print('Error updating subscription: $e');
      rethrow;
    }
  }

  /// Cancel a subscription
  Future<SubscriptionModel> cancelSubscription(String id) async {
    try {
      final response = await _supabase
          .from('product_subscriptions')
          .update({
            'status': 'cancelled',
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', id)
          .select()
          .single();

      return SubscriptionModel.fromJson(response);
    } catch (e) {
      print('Error cancelling subscription: $e');
      rethrow;
    }
  }

  /// Renew a subscription
  Future<SubscriptionModel> renewSubscription({
    required String id,
    required DateTime newExpiresAt,
    String? newPlanType,
  }) async {
    try {
      final updates = <String, dynamic>{
        'status': 'active',
        'expires_at': newExpiresAt.toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (newPlanType != null) updates['plan_type'] = newPlanType;

      final response = await _supabase
          .from('product_subscriptions')
          .update(updates)
          .eq('id', id)
          .select()
          .single();

      return SubscriptionModel.fromJson(response);
    } catch (e) {
      print('Error renewing subscription: $e');
      rethrow;
    }
  }

  /// Delete a subscription
  Future<void> deleteSubscription(String id) async {
    try {
      await _supabase.from('product_subscriptions').delete().eq('id', id);
    } catch (e) {
      print('Error deleting subscription: $e');
      rethrow;
    }
  }
}
