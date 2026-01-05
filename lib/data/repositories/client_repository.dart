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

  /// Create a new client
  Future<ClientModel> createClient({
    required String name,
    required String slug,
    String? email,
    String? phone,
    String? address,
    String? country,
    String? ownerId,
    bool isActive = true,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _supabase
          .from('clients')
          .insert({
            'name': name,
            'slug': slug,
            'email': email,
            'phone': phone,
            'address': address,
            'country': country,
            'owner_id': ownerId,
            'is_active': isActive,
            'metadata': metadata ?? {},
          })
          .select()
          .single();

      return ClientModel.fromJson(response);
    } catch (e) {
      print('Error creating client: $e');
      rethrow;
    }
  }

  /// Update an existing client
  Future<ClientModel> updateClient({
    required String id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? country,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final updates = <String, dynamic>{
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (name != null) updates['name'] = name;
      if (email != null) updates['email'] = email;
      if (phone != null) updates['phone'] = phone;
      if (address != null) updates['address'] = address;
      if (country != null) updates['country'] = country;
      if (isActive != null) updates['is_active'] = isActive;
      if (metadata != null) updates['metadata'] = metadata;

      final response = await _supabase
          .from('clients')
          .update(updates)
          .eq('id', id)
          .select()
          .single();

      return ClientModel.fromJson(response);
    } catch (e) {
      print('Error updating client: $e');
      rethrow;
    }
  }

  /// Delete a client
  Future<void> deleteClient(String id) async {
    try {
      await _supabase.from('clients').delete().eq('id', id);
    } catch (e) {
      print('Error deleting client: $e');
      rethrow;
    }
  }

  /// Toggle client active status
  Future<ClientModel> toggleClientStatus(String id, bool isActive) async {
    try {
      final response = await _supabase
          .from('clients')
          .update({
            'is_active': isActive,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', id)
          .select()
          .single();

      return ClientModel.fromJson(response);
    } catch (e) {
      print('Error toggling client status: $e');
      rethrow;
    }
  }

  /// Search clients
  Future<List<ClientModel>> searchClients(String query) async {
    try {
      final response = await _supabase
          .from('clients')
          .select()
          .or('name.ilike.%$query%,email.ilike.%$query%,slug.ilike.%$query%')
          .order('name');

      return (response as List)
          .map((e) => ClientModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error searching clients: $e');
      rethrow;
    }
  }
}
