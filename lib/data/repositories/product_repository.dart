import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/product_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for products
class ProductRepository {
  ProductRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get all products
  Future<List<ProductModel>> getProducts({bool onlyActive = false}) async {
    try {
      var query = _supabase.from('products').select();

      if (onlyActive) {
        query = query.eq('is_active', true);
      }

      final response = await query.order('created_at', ascending: false);

      return (response as List)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching products: $e');
      rethrow;
    }
  }

  /// Get product by ID
  Future<ProductModel> getProduct(String id) async {
    try {
      final response = await _supabase
          .from('products')
          .select()
          .eq('id', id)
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      print('Error fetching product: $e');
      rethrow;
    }
  }

  /// Get product count
  Future<int> getProductCount({bool onlyActive = false}) async {
    try {
      var query = _supabase.from('products').select('id');

      if (onlyActive) {
        query = query.eq('is_active', true);
      }

      final response = await query.count(CountOption.exact);
      return response.count;
    } catch (e) {
      print('Error counting products: $e');
      rethrow;
    }
  }

  /// Create a new product
  Future<ProductModel> createProduct({
    required String name,
    required String schemaName,
    String? description,
    bool isActive = true,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _supabase
          .from('products')
          .insert({
            'name': name,
            'schema_name': schemaName,
            'description': description,
            'is_active': isActive,
            'metadata': metadata ?? {},
          })
          .select()
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      print('Error creating product: $e');
      rethrow;
    }
  }

  /// Update an existing product
  Future<ProductModel> updateProduct({
    required String id,
    String? name,
    String? description,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final updates = <String, dynamic>{
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (name != null) updates['name'] = name;
      if (description != null) updates['description'] = description;
      if (isActive != null) updates['is_active'] = isActive;
      if (metadata != null) updates['metadata'] = metadata;

      final response = await _supabase
          .from('products')
          .update(updates)
          .eq('id', id)
          .select()
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      print('Error updating product: $e');
      rethrow;
    }
  }

  /// Toggle product active status
  Future<ProductModel> toggleProductStatus(String id, bool isActive) async {
    return updateProduct(id: id, isActive: isActive);
  }

  /// Delete a product (soft delete by setting is_active = false)
  Future<void> deleteProduct(String id) async {
    try {
      await _supabase.from('products').delete().eq('id', id);
    } catch (e) {
      print('Error deleting product: $e');
      rethrow;
    }
  }

  /// Get product statistics
  Future<Map<String, dynamic>> getProductStats(String productId) async {
    try {
      // Get subscription count
      final subsCount = await _supabase
          .from('product_subscriptions')
          .select('id')
          .eq('product_id', productId)
          .count(CountOption.exact);

      // Get active subscription count
      final activeSubsCount = await _supabase
          .from('product_subscriptions')
          .select('id')
          .eq('product_id', productId)
          .eq('status', 'active')
          .count(CountOption.exact);

      // Get user access count
      final usersCount = await _supabase
          .from('client_product_access')
          .select('id')
          .eq('product_id', productId)
          .count(CountOption.exact);

      return {
        'total_subscriptions': subsCount.count,
        'active_subscriptions': activeSubsCount.count,
        'total_users': usersCount.count,
      };
    } catch (e) {
      print('Error fetching product stats: $e');
      return {
        'total_subscriptions': 0,
        'active_subscriptions': 0,
        'total_users': 0,
      };
    }
  }
}
