import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/data/repositories/repositories.dart';

/// Provider for SubscriptionRepository
final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  return SubscriptionRepository();
});

/// Provider for all subscriptions
final subscriptionsProvider = FutureProvider<List<SubscriptionModel>>((
  ref,
) async {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return repository.getSubscriptions();
});

/// Provider for active subscriptions only
final activeSubscriptionsProvider = FutureProvider<List<SubscriptionModel>>((
  ref,
) async {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return repository.getSubscriptions(status: 'active');
});

/// Provider for subscriptions by status
final subscriptionsByStatusProvider =
    FutureProvider.family<List<SubscriptionModel>, String>((ref, status) async {
      final repository = ref.watch(subscriptionRepositoryProvider);
      return repository.getSubscriptions(status: status);
    });

/// Provider for client subscriptions
final clientSubscriptionsProvider =
    FutureProvider.family<List<SubscriptionModel>, String>((
      ref,
      clientId,
    ) async {
      final repository = ref.watch(subscriptionRepositoryProvider);
      return repository.getClientSubscriptions(clientId);
    });

/// Provider for product subscriptions
final productSubscriptionsProvider =
    FutureProvider.family<List<SubscriptionModel>, String>((
      ref,
      productId,
    ) async {
      final repository = ref.watch(subscriptionRepositoryProvider);
      return repository.getProductSubscriptions(productId);
    });

/// Provider for subscription count
final activeSubscriptionCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return repository.getActiveSubscriptionsCount();
});

/// Provider for expiring subscriptions
final expiringSubscriptionsProvider =
    FutureProvider.family<List<SubscriptionModel>, int>((ref, days) async {
      final repository = ref.watch(subscriptionRepositoryProvider);
      return repository.getExpiringSubscriptions(withinDays: days);
    });

/// Provider for subscriptions expiring soon (30 days default)
final subscriptionsExpiringSoonProvider =
    FutureProvider<List<SubscriptionModel>>((ref) async {
      final repository = ref.watch(subscriptionRepositoryProvider);
      return repository.getExpiringSubscriptions(withinDays: 30);
    });

/// Provider for a specific subscription (with parameter)
final subscriptionProvider = FutureProvider.family<SubscriptionModel, String>((
  ref,
  subscriptionId,
) async {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return repository.getSubscription(subscriptionId);
});

/// Notifier for subscription CRUD operations
class SubscriptionNotifier extends StateNotifier<AsyncValue<void>> {
  SubscriptionNotifier(this._repository, this._ref)
    : super(const AsyncValue.data(null));

  final SubscriptionRepository _repository;
  final Ref _ref;

  /// Create a new subscription
  Future<SubscriptionModel?> createSubscription({
    required String productId,
    required String clientId,
    required String tenantId,
    required String planType,
    required DateTime expiresAt,
    String status = 'active',
    Map<String, dynamic>? metadata,
  }) async {
    state = const AsyncValue.loading();
    try {
      final subscription = await _repository.createSubscription(
        productId: productId,
        clientId: clientId,
        tenantId: tenantId,
        planType: planType,
        expiresAt: expiresAt,
        status: status,
        metadata: metadata,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return subscription;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Update a subscription
  Future<SubscriptionModel?> updateSubscription({
    required String id,
    String? planType,
    String? status,
    DateTime? expiresAt,
    Map<String, dynamic>? metadata,
  }) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.updateSubscription(
        id: id,
        planType: planType,
        status: status,
        expiresAt: expiresAt,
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

  /// Cancel a subscription
  Future<SubscriptionModel?> cancelSubscription(String id) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.cancelSubscription(id);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Renew a subscription
  Future<SubscriptionModel?> renewSubscription({
    required String id,
    required DateTime newExpiresAt,
    String? newPlanType,
  }) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.renewSubscription(
        id: id,
        newExpiresAt: newExpiresAt,
        newPlanType: newPlanType,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Delete a subscription
  Future<bool> deleteSubscription(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteSubscription(id);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  void _invalidateProviders() {
    _ref.invalidate(subscriptionsProvider);
    _ref.invalidate(activeSubscriptionsProvider);
    _ref.invalidate(activeSubscriptionCountProvider);
    _ref.invalidate(subscriptionsExpiringSoonProvider);
  }
}

/// Provider for SubscriptionNotifier
final subscriptionNotifierProvider =
    StateNotifierProvider<SubscriptionNotifier, AsyncValue<void>>((ref) {
      final repository = ref.watch(subscriptionRepositoryProvider);
      return SubscriptionNotifier(repository, ref);
    });
