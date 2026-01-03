import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:techwareafricaadimn/data/models/user_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for authentication operations
class AuthRepository {
  AuthRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;

  /// Get current user
  User? get currentUser => _supabase.currentUser;

  /// Check if authenticated
  bool get isAuthenticated => _supabase.isAuthenticated;

  /// Sign in with email and password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return _supabase.signInWithEmailPassword(email: email, password: password);
  }

  /// Sign out
  Future<void> signOut() async {
    await _supabase.signOut();
  }

  /// Reset password
  Future<void> resetPassword(String email) async {
    await _supabase.resetPassword(email);
  }

  /// Get user profile from database
  Future<UserModel?> getUserProfile(String userId) async {
    final response = await _supabase
        .from('global_users')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) return null;

    return UserModel.fromJson(response);
  }

  /// Update user profile
  Future<void> updateUserProfile(UserModel user) async {
    await _supabase
        .from('global_users')
        .update({
          'first_name': user.firstName,
          'last_name': user.lastName,
          'phone': user.phone,
          'avatar_url': user.avatarUrl,
        })
        .eq('id', user.id);
  }

  /// Listen to auth state changes
  Stream<AuthState> get authStateChanges => _supabase.authStateChanges;
}
