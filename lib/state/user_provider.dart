import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/user_model.dart';
import 'package:techwareafricaadimn/data/repositories/auth_repository.dart';
import 'package:techwareafricaadimn/data/repositories/user_repository.dart';
import 'package:techwareafricaadimn/state/auth_provider.dart';

/// User state notifier
class UserNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  UserNotifier(this._repository, this._ref)
    : super(const AsyncValue.loading()) {
    _init();
  }

  final AuthRepository _repository;
  final Ref _ref;

  void _init() {
    final authState = _ref.read(authProvider);
    authState.whenOrNull(
      authenticated: (userId) => loadUser(userId),
      unauthenticated: () => state = const AsyncValue.data(null),
    );

    // Listen to auth changes
    _ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        authenticated: (userId) => loadUser(userId),
        unauthenticated: () => state = const AsyncValue.data(null),
      );
    });
  }

  /// Load user profile
  Future<void> loadUser(String userId) async {
    state = const AsyncValue.loading();
    try {
      final user = await _repository.getUserProfile(userId);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Refresh user data
  Future<void> refresh() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId != null) {
      await loadUser(userId);
    }
  }

  /// Update user profile
  Future<void> updateProfile(UserModel user) async {
    try {
      await _repository.updateUserProfile(user);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

/// User provider
final userProvider =
    StateNotifierProvider<UserNotifier, AsyncValue<UserModel?>>((ref) {
      final repository = ref.watch(authRepositoryProvider);
      return UserNotifier(repository, ref);
    });

/// Convenience provider for current user
final currentUserProvider = Provider<UserModel?>((ref) {
  return ref.watch(userProvider).valueOrNull;
});

/// Check if current user is super admin
final isSuperAdminProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user?.isSuperAdmin ?? false;
});

/// Check if current user is admin
final isAdminProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user?.isAdmin ?? false;
});

// ============================================================================
// User Management Providers (CRUD for all users)
// ============================================================================

/// Provider for UserRepository
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

/// Provider for all users
final allUsersProvider = FutureProvider<List<UserModel>>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUsers();
});

/// Provider for active users only
final activeUsersProvider = FutureProvider<List<UserModel>>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUsers(onlyActive: true);
});

/// Provider for users by role
final usersByRoleProvider = FutureProvider.family<List<UserModel>, String>((
  ref,
  role,
) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUsersByRole(role);
});

/// Provider for client users
final clientUsersProvider = FutureProvider.family<List<UserModel>, String>((
  ref,
  clientId,
) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getClientUsers(clientId);
});

/// Provider for user count
final userCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUserCount();
});

/// Provider for active user count
final activeUserCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUserCount(onlyActive: true);
});

/// Provider for a specific user (with parameter)
final singleUserProvider = FutureProvider.family<UserModel, String>((
  ref,
  userId,
) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUser(userId);
});

/// Provider for user search
final userSearchProvider = FutureProvider.family<List<UserModel>, String>((
  ref,
  query,
) async {
  if (query.isEmpty) return [];
  final repository = ref.watch(userRepositoryProvider);
  return repository.searchUsers(query);
});

/// Notifier for user CRUD operations
class UserManagementNotifier extends StateNotifier<AsyncValue<void>> {
  UserManagementNotifier(this._repository, this._ref)
    : super(const AsyncValue.data(null));

  final UserRepository _repository;
  final Ref _ref;

  /// Create a new user
  Future<UserModel?> createUser({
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
    state = const AsyncValue.loading();
    try {
      final user = await _repository.createUser(
        email: email,
        role: role,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        clientId: clientId,
        permissions: permissions,
        allowedProducts: allowedProducts,
        isActive: isActive,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return user;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Update a user
  Future<UserModel?> updateUser({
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
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.updateUser(
        id: id,
        email: email,
        role: role,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        clientId: clientId,
        avatarUrl: avatarUrl,
        permissions: permissions,
        allowedProducts: allowedProducts,
        isActive: isActive,
      );
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Toggle user active status
  Future<UserModel?> toggleUserStatus(String id, bool isActive) async {
    state = const AsyncValue.loading();
    try {
      final updated = await _repository.toggleUserStatus(id, isActive);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return updated;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }

  /// Delete a user
  Future<bool> deleteUser(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteUser(id);
      state = const AsyncValue.data(null);
      _invalidateProviders();
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  void _invalidateProviders() {
    _ref.invalidate(allUsersProvider);
    _ref.invalidate(activeUsersProvider);
    _ref.invalidate(userCountProvider);
    _ref.invalidate(activeUserCountProvider);
  }
}

/// Provider for UserManagementNotifier
final userManagementNotifierProvider =
    StateNotifierProvider<UserManagementNotifier, AsyncValue<void>>((ref) {
      final repository = ref.watch(userRepositoryProvider);
      return UserManagementNotifier(repository, ref);
    });
