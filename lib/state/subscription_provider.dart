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

/// Provider for subscription count
final activeSubscriptionCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return repository.getActiveSubscriptionsCount();
});

/// Provider for a specific subscription (with parameter)
final subscriptionProvider = FutureProvider.family<SubscriptionModel, String>((
  ref,
  subscriptionId,
) async {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return repository.getSubscription(subscriptionId);
});
