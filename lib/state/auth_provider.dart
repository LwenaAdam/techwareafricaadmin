import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:techwareafricaadimn/data/models/auth_state.dart';
import 'package:techwareafricaadimn/data/repositories/auth_repository.dart';

/// Auth repository provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

/// Auth state notifier
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._repository) : super(const AuthState.initial()) {
    _init();
  }

  final AuthRepository _repository;
  StreamSubscription<supabase.AuthState>? _authSubscription;

  void _init() {
    // Check initial auth state
    if (_repository.isAuthenticated) {
      state = AuthState.authenticated(userId: _repository.currentUser!.id);
    } else {
      state = const AuthState.unauthenticated();
    }

    // Listen to auth changes
    _authSubscription = _repository.authStateChanges.listen((authState) {
      final session = authState.session;
      if (session != null) {
        state = AuthState.authenticated(userId: session.user.id);
      } else {
        state = const AuthState.unauthenticated();
      }
    });
  }

  /// Sign in with email and password
  Future<void> signIn({required String email, required String password}) async {
    state = const AuthState.loading();

    try {
      await _repository.signIn(email: email, password: password);
      // State will be updated by the auth listener
    } catch (e) {
      state = AuthState.error(message: _getErrorMessage(e));
    }
  }

  /// Sign out
  Future<void> signOut() async {
    state = const AuthState.loading();
    try {
      await _repository.signOut();
      state = const AuthState.unauthenticated();
    } catch (e) {
      state = AuthState.error(message: _getErrorMessage(e));
    }
  }

  /// Reset password
  Future<bool> resetPassword(String email) async {
    try {
      await _repository.resetPassword(email);
      return true;
    } catch (e) {
      state = AuthState.error(message: _getErrorMessage(e));
      return false;
    }
  }

  String _getErrorMessage(Object error) {
    if (error is supabase.AuthException) {
      return error.message;
    }
    return 'An unexpected error occurred. Please try again.';
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}

/// Auth state provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

/// Convenience provider for checking if authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState is AuthAuthenticated;
});

/// Convenience provider for getting current user ID
final currentUserIdProvider = Provider<String?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.whenOrNull(authenticated: (userId) => userId);
});
