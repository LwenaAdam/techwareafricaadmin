import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/client_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for clients
class ClientRepository {
  ClientRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get all clients
  Future<List<ClientModel>> getClients({bool onlyActive = false}) async {
    try {
      var query = _supabase.from('clients').select();

      if (onlyActive) {
        query = query.eq('is_active', true);
      }

      final response = await query.order('created_at', ascending: false);

      return (response as List)
          .map((e) => ClientModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching clients: $e');
      rethrow;
    }
  }

  /// Get client by ID
  Future<ClientModel> getClient(String id) async {
    try {
      final response = await _supabase
          .from('clients')
          .select()
          .eq('id', id)
          .single();

      return ClientModel.fromJson(response);
    } catch (e) {
      print('Error fetching client: $e');
      rethrow;
    }
  }

  /// Get clients created this month
  Future<List<ClientModel>> getClientsThisMonth() async {
    try {
      final now = DateTime.now();
      final startOfMonth = DateTime(
        now.year,
        now.month,
        1,
      ).toUtc().toIso8601String();

      final response = await _supabase
          .from('clients')
          .select()
          .gte('created_at', startOfMonth)
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => ClientModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching clients this month: $e');
      rethrow;
    }
  }

  /// Get client count
  Future<int> getClientCount({bool onlyActive = false}) async {
    try {
      var query = _supabase.from('clients').select('id');

      if (onlyActive) {
        query = query.eq('is_active', true);
      }

      final response = await query.count(CountOption.exact);
      return response.count;
    } catch (e) {
      print('Error counting clients: $e');
      rethrow;
    }
  }
}
