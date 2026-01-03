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
