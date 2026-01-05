import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/data/repositories/repositories.dart';

/// Provider for ProductRepository
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

/// Provider for all products with auto-refresh
final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProducts();
});

/// Provider for active products only
final activeProductsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProducts(onlyActive: true);
});

/// Provider for product count
final productCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProductCount();
});

/// Provider for active product count
final activeProductCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProductCount(onlyActive: true);
});

/// Provider for a specific product (with parameter)
final productProvider = FutureProvider.family<ProductModel, String>((
  ref,
  productId,
) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProduct(productId);
});

/// Notifier for product CRUD operations
class ProductNotifier extends StateNotifier<AsyncValue<void>> {
  ProductNotifier(this._repository, this._ref)
    : super(const AsyncValue.data(null));

  final ProductRepository _repository;
  final Ref _ref;

  /// Create a new product
  Future<ProductModel?> createProduct({
    required String name,
    required String schemaName,
    String? description,
    bool isActive = true,
  }) async {
    state = const AsyncValue.loading();
    try {
      final product = await _repository.createProduct(
        name: name,
        schemaName: schemaName,
        description: description,
        isActive: isActive,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return product;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Update an existing product
  Future<ProductModel?> updateProduct({
    required String id,
    String? name,
    String? description,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.updateProduct(
        id: id,
        name: name,
        description: description,
        isActive: isActive,
        metadata: metadata,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Delete a product
  Future<bool> deleteProduct(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteProduct(id);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  /// Toggle product active status
  Future<ProductModel?> toggleProductStatus(String id, bool isActive) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.toggleProductStatus(id, isActive);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  void _invalidateProviders() {
    _ref.invalidate(productsProvider);
    _ref.invalidate(activeProductsProvider);
    _ref.invalidate(productCountProvider);
    _ref.invalidate(activeProductCountProvider);
  }
}

/// Provider for ProductNotifier
final productNotifierProvider =
    StateNotifierProvider<ProductNotifier, AsyncValue<void>>((ref) {
      final repository = ref.watch(productRepositoryProvider);
      return ProductNotifier(repository, ref);
    });
