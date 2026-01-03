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
}
