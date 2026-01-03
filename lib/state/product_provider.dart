import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/data/repositories/repositories.dart';

/// Provider for ProductRepository
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

/// Provider for all products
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
