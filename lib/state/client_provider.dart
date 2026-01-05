import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/data/repositories/repositories.dart';

/// Provider for ClientRepository
final clientRepositoryProvider = Provider<ClientRepository>((ref) {
  return ClientRepository();
});

/// Provider for all clients
final clientsProvider = FutureProvider<List<ClientModel>>((ref) async {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.getClients();
});

/// Provider for active clients only
final activeClientsProvider = FutureProvider<List<ClientModel>>((ref) async {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.getClients(onlyActive: true);
});

/// Provider for clients created this month
final newClientsProvider = FutureProvider<List<ClientModel>>((ref) async {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.getClientsThisMonth();
});

/// Provider for client count
final clientCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.getClientCount();
});

/// Provider for active client count
final activeClientCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.getClientCount(onlyActive: true);
});

/// Provider for a specific client (with parameter)
final clientProvider = FutureProvider.family<ClientModel, String>((
  ref,
  clientId,
) async {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.getClient(clientId);
});

/// Provider for client search
final clientSearchProvider = FutureProvider.family<List<ClientModel>, String>((
  ref,
  query,
) async {
  if (query.isEmpty) return [];
  final repository = ref.watch(clientRepositoryProvider);
  return repository.searchClients(query);
});

/// Notifier for client CRUD operations
class ClientNotifier extends StateNotifier<AsyncValue<void>> {
  ClientNotifier(this._repository, this._ref)
    : super(const AsyncValue.data(null));

  final ClientRepository _repository;
  final Ref _ref;

  /// Create a new client
  Future<ClientModel?> createClient({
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
    state = const AsyncValue.loading();
    try {
      final client = await _repository.createClient(
        name: name,
        slug: slug,
        email: email,
        phone: phone,
        address: address,
        country: country,
        ownerId: ownerId,
        isActive: isActive,
        metadata: metadata,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return client;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Update an existing client
  Future<ClientModel?> updateClient({
    required String id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? country,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.updateClient(
        id: id,
        name: name,
        email: email,
        phone: phone,
        address: address,
        country: country,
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

  /// Delete a client
  Future<bool> deleteClient(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteClient(id);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  /// Toggle client active status
  Future<ClientModel?> toggleClientStatus(String id, bool isActive) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.toggleClientStatus(id, isActive);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  void _invalidateProviders() {
    _ref.invalidate(clientsProvider);
    _ref.invalidate(activeClientsProvider);
    _ref.invalidate(newClientsProvider);
    _ref.invalidate(clientCountProvider);
    _ref.invalidate(activeClientCountProvider);
  }
}

/// Provider for ClientNotifier
final clientNotifierProvider =
    StateNotifierProvider<ClientNotifier, AsyncValue<void>>((ref) {
      final repository = ref.watch(clientRepositoryProvider);
      return ClientNotifier(repository, ref);
    });
