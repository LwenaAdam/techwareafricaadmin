import 'package:flutter/foundation.dart';
import 'package:techwareafricaadimn/data/models/sms_gateway_models.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for SMS Gateway administration
class SmsGatewayAdminRepository {
  SmsGatewayAdminRepository({SupabaseService? supabaseService})
      : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Fetch all sender ID requests with optional status filtering
  Future<List<SenderIdRequest>> getSenderIdRequests({String? statusFilter}) async {
    try {
      var query = _supabase.client
          .schema('sms_gateway')
          .from('sender_id_requests')
          .select();

      if (statusFilter != null && statusFilter.isNotEmpty && statusFilter.toLowerCase() != 'all') {
        query = query.eq('status', statusFilter.toLowerCase());
      }

      final response = await query.order('created_at', ascending: false);
      return (response as List<dynamic>)
          .map((e) => SenderIdRequest.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('Error fetching sender ID requests: $e');
      return [];
    }
  }

  /// Approve or reject a sender ID request
  Future<bool> updateSenderIdStatus({
    required String id,
    required String status,
    String? adminNotes,
  }) async {
    try {
      final user = _supabase.currentUser;
      final payload = <String, dynamic>{
        'status': status.toLowerCase(),
        'reviewed_by': user?.id,
        'reviewed_at': DateTime.now().toUtc().toIso8601String(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };
      if (adminNotes != null && adminNotes.isNotEmpty) {
        payload['admin_notes'] = adminNotes;
      }

      await _supabase.client
          .schema('sms_gateway')
          .from('sender_id_requests')
          .update(payload)
          .eq('id', id);

      return true;
    } catch (e) {
      debugPrint('Error updating sender ID status: $e');
      return false;
    }
  }

  /// Fetch SMS payments (Palm Pesa transactions)
  Future<List<SmsPayment>> getPayments({int limit = 100}) async {
    try {
      final response = await _supabase.client
          .schema('sms_gateway')
          .from('payments')
          .select()
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List<dynamic>)
          .map((e) => SmsPayment.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('Error fetching SMS payments: $e');
      return [];
    }
  }

  /// Fetch client quotas and tenant settings
  Future<List<SmsTenantQuota>> getClientQuotas() async {
    try {
      final response = await _supabase.client
          .schema('sms_gateway')
          .from('tenant_settings')
          .select();

      // Attempt to load tenant names if tenants table exists
      final tenantNames = <String, String>{};
      try {
        final tenantsRes = await _supabase.client
            .schema('sms_gateway')
            .from('tenants')
            .select('id, name');
        for (final t in (tenantsRes as List<dynamic>)) {
          final map = t as Map<String, dynamic>;
          tenantNames[map['id'] as String] = map['name'] as String? ?? '';
        }
      } catch (_) {}

      return (response as List<dynamic>).map((e) {
        final map = e as Map<String, dynamic>;
        final tid = map['tenant_id'] as String? ?? '';
        return SmsTenantQuota.fromJson(map, tenantName: tenantNames[tid]);
      }).toList();
    } catch (e) {
      debugPrint('Error fetching client quotas: $e');
      return [];
    }
  }

  /// Update client SMS quota & plan
  Future<bool> updateClientQuota({
    required String tenantId,
    required int monthlyQuota,
    required int dailyQuota,
    required String planType,
    required bool enableBulkSms,
  }) async {
    try {
      await _supabase.client
          .schema('sms_gateway')
          .from('tenant_settings')
          .update({
            'monthly_sms_quota': monthlyQuota,
            'daily_sms_quota': dailyQuota,
            'plan_type': planType,
            'enable_bulk_sms': enableBulkSms,
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq('tenant_id', tenantId);

      return true;
    } catch (e) {
      debugPrint('Error updating client quota: $e');
      return false;
    }
  }
}
