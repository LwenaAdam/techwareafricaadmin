import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String role,
    @Default([]) List<String> permissions,
    @Default([]) List<String> allowedProducts,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? phone,
    String? clientId,
    @Default(true) bool isActive,
    DateTime? createdAt,
    DateTime? lastLoginAt,
  }) = _UserModel;

  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Get full name
  String get fullName {
    if (firstName == null && lastName == null) return email;
    return '${firstName ?? ''} ${lastName ?? ''}'.trim();
  }

  /// Get display name (first name or email)
  String get displayName => firstName ?? email.split('@').first;

  /// Check if user is super admin
  bool get isSuperAdmin => role == 'super_admin';

  /// Check if user is admin
  bool get isAdmin => role == 'admin' || isSuperAdmin;

  /// Check if user has a specific permission
  bool hasPermission(String permission) {
    if (isSuperAdmin) return true;
    return permissions.contains(permission);
  }

  /// Check if user has access to a specific product
  bool hasProductAccess(String productId) {
    if (isSuperAdmin) return true;
    return allowedProducts.contains(productId);
  }
}
