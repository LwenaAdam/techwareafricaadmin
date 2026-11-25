import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/user_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for global users
class UserRepository {
  UserRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Fetch product IDs that a user has access to from client_product_access
  Future<List<String>> _getProductAccessForUser(String userId) async {
    try {
      final response = await _supabase
          .from('client_product_access')
          .select('product_id')
          .eq('user_id', userId);

      return (response as List<dynamic>)
          .map((e) => (e as Map<String, dynamic>)['product_id'] as String)
          .toList();
    } catch (e) {
      print('Error fetching product access for user $userId: $e');
      return []; // Return empty on error, don't break user loading
    }
  }

  /// Fetch product access for multiple users at once (batch optimization)
  Future<Map<String, List<String>>> _getProductAccessForUsers(
    List<String> userIds,
  ) async {
    if (userIds.isEmpty) return {};

    try {
      final response = await _supabase
          .from('client_product_access')
          .select('user_id, product_id')
          .inFilter('user_id', userIds);

      final accessMap = <String, List<String>>{};
      for (final row in (response as List<dynamic>).cast<Map<String, dynamic>>()) {
        final userId = row['user_id'] as String;
        final productId = row['product_id'] as String;
        accessMap.putIfAbsent(userId, () => []).add(productId);
      }
      return accessMap;
    } catch (e) {
      print('Error fetching batch product access: $e');
      return {};
    }
  }

  /// Enrich a single user map with product access
  Map<String, dynamic> _enrichUserWithProducts(
    Map<String, dynamic> userData,
    List<String> productIds,
  ) {
    return {
      ...userData,
      'allowedProducts': productIds,
    };
  }

  /// Get all users
  Future<List<UserModel>> getUsers({bool onlyActive = false}) async {
    try {
      var query = _supabase.from('global_users').select();

      if (onlyActive) {
        query = query.eq('is_active', true);
      }

      final response = await query.order('created_at', ascending: false);
      final users = (response as List<dynamic>).cast<Map<String, dynamic>>();

      // Get all user IDs and batch fetch product access
      final userIds = users.map((u) => u['id'] as String).toList();
      final productAccessMap = await _getProductAccessForUsers(userIds);

      // Enrich each user with their product access
      return users.map((userData) {
        final userId = userData['id'] as String;
        final products = productAccessMap[userId] ?? [];
        return UserModel.fromJson(
          _enrichUserWithProducts(userData, products),
        );
      }).toList();
    } catch (e) {
      print('Error fetching users: $e');
      rethrow;
    }
  }

  /// Get user by ID
  Future<UserModel> getUser(String id) async {
    try {
      final response = await _supabase
          .from('global_users')
          .select()
          .eq('id', id)
          .single();

      // Fetch product access for this user
      final productIds = await _getProductAccessForUser(id);

      return UserModel.fromJson(
        _enrichUserWithProducts(response, productIds),
      );
    } catch (e) {
      print('Error fetching user: $e');
      rethrow;
    }
  }

  /// Get user by email
  Future<UserModel?> getUserByEmail(String email) async {
    try {
      final response = await _supabase
          .from('global_users')
          .select()
          .eq('email', email)
          .maybeSingle();

      if (response == null) return null;

      // Fetch product access for this user
      final userId = response['id'] as String;
      final productIds = await _getProductAccessForUser(userId);

      return UserModel.fromJson(
        _enrichUserWithProducts(response, productIds),
      );
    } catch (e) {
      print('Error fetching user by email: $e');
      rethrow;
    }
  }

  /// Get users by role
  Future<List<UserModel>> getUsersByRole(String role) async {
    try {
      final response = await _supabase
          .from('global_users')
          .select()
          .eq('role', role)
          .order('created_at', ascending: false);

      final users = (response as List<dynamic>).cast<Map<String, dynamic>>();

      // Batch fetch product access for all users
      final userIds = users.map((u) => u['id'] as String).toList();
      final productAccessMap = await _getProductAccessForUsers(userIds);

      return users.map((userData) {
        final userId = userData['id'] as String;
        final products = productAccessMap[userId] ?? [];
        return UserModel.fromJson(
          _enrichUserWithProducts(userData, products),
        );
      }).toList();
    } catch (e) {
      print('Error fetching users by role: $e');
      rethrow;
    }
  }

  /// Get users for a specific client
  Future<List<UserModel>> getClientUsers(String clientId) async {
    try {
      final response = await _supabase
          .from('global_users')
          .select()
          .eq('client_id', clientId)
          .order('created_at', ascending: false);

      final users = (response as List<dynamic>).cast<Map<String, dynamic>>();

      // Batch fetch product access for all users
      final userIds = users.map((u) => u['id'] as String).toList();
      final productAccessMap = await _getProductAccessForUsers(userIds);

      return users.map((userData) {
        final userId = userData['id'] as String;
        final products = productAccessMap[userId] ?? [];
        return UserModel.fromJson(
          _enrichUserWithProducts(userData, products),
        );
      }).toList();
    } catch (e) {
      print('Error fetching client users: $e');
      rethrow;
    }
  }

  /// Get user count
  Future<int> getUserCount({bool onlyActive = false}) async {
    try {
      var query = _supabase.from('global_users').select('id');

      if (onlyActive) {
        query = query.eq('is_active', true);
      }

      final response = await query.count(CountOption.exact);
      return response.count;
    } catch (e) {
      print('Error counting users: $e');
      rethrow;
    }
  }

  /// Create a new user
  Future<UserModel> createUser({
    required String email,
    required String role,
    String? firstName,
    String? lastName,
    String? phone,
    String? clientId,
    List<String>? permissions,
    List<String>? allowedProducts,
    bool isActive = true,
  }) async {
    try {
      final response = await _supabase
          .from('global_users')
          .insert({
            'email': email,
            'role': role,
            'first_name': firstName,
            'last_name': lastName,
            'phone': phone,
            'client_id': clientId,
            'permissions': permissions ?? [],
            'allowed_products': allowedProducts ?? [],
            'is_active': isActive,
          })
          .select()
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      print('Error creating user: $e');
      rethrow;
    }
  }

  /// Update a user
  Future<UserModel> updateUser({
    required String id,
    String? email,
    String? role,
    String? firstName,
    String? lastName,
    String? phone,
    String? clientId,
    String? avatarUrl,
    List<String>? permissions,
    List<String>? allowedProducts,
    bool? isActive,
  }) async {
    try {
      final updates = <String, dynamic>{};

      if (email != null) updates['email'] = email;
      if (role != null) updates['role'] = role;
      if (firstName != null) updates['first_name'] = firstName;
      if (lastName != null) updates['last_name'] = lastName;
      if (phone != null) updates['phone'] = phone;
      if (clientId != null) updates['client_id'] = clientId;
      if (avatarUrl != null) updates['avatar_url'] = avatarUrl;
      if (permissions != null) updates['permissions'] = permissions;
      if (allowedProducts != null) {
        updates['allowed_products'] = allowedProducts;
      }
      if (isActive != null) updates['is_active'] = isActive;

      final response = await _supabase
          .from('global_users')
          .update(updates)
          .eq('id', id)
          .select()
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      print('Error updating user: $e');
      rethrow;
    }
  }

  /// Toggle user active status
  Future<UserModel> toggleUserStatus(String id, bool isActive) async {
    try {
      final response = await _supabase
          .from('global_users')
          .update({'is_active': isActive})
          .eq('id', id)
          .select()
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      print('Error toggling user status: $e');
      rethrow;
    }
  }

  /// Delete a user
  Future<void> deleteUser(String id) async {
    try {
      await _supabase.from('global_users').delete().eq('id', id);
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }

  /// Search users
  Future<List<UserModel>> searchUsers(String query) async {
    try {
      final response = await _supabase
          .from('global_users')
          .select()
          .or(
            'email.ilike.%$query%,first_name.ilike.%$query%,last_name.ilike.%$query%',
          )
          .order('email');

      final users = (response as List<dynamic>).cast<Map<String, dynamic>>();

      // Batch fetch product access for all users
      final userIds = users.map((u) => u['id'] as String).toList();
      final productAccessMap = await _getProductAccessForUsers(userIds);

      return users.map((userData) {
        final userId = userData['id'] as String;
        final products = productAccessMap[userId] ?? [];
        return UserModel.fromJson(
          _enrichUserWithProducts(userData, products),
        );
      }).toList();
    } catch (e) {
      print('Error searching users: $e');
      rethrow;
    }
  }

  /// Update last login timestamp
  Future<void> updateLastLogin(String id) async {
    try {
      await _supabase
          .from('global_users')
          .update({'last_login_at': DateTime.now().toIso8601String()})
          .eq('id', id);
    } catch (e) {
      print('Error updating last login: $e');
      // Don't rethrow - this is not critical
    }
  }
}
