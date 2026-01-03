import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/user_model.dart';
import 'package:techwareafricaadimn/data/repositories/auth_repository.dart';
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
