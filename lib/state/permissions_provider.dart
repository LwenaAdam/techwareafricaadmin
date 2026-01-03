import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/core/constants/permission_constants.dart';
import 'package:techwareafricaadimn/state/user_provider.dart';

/// Provider for user permissions
final permissionsProvider = Provider<List<String>>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];

  // Super admin has all permissions
  if (user.isSuperAdmin) {
    return RolePermissions.superAdminPermissions;
  }

  // Return user's permissions or role-based defaults
  if (user.permissions.isNotEmpty) {
    return user.permissions;
  }

  // Fallback to role-based permissions
  final role = GlobalRole.values.firstWhere(
    (r) => r.value == user.role,
    orElse: () => GlobalRole.employee,
  );

  return RolePermissions.getPermissionsForRole(role);
});

/// Check if user has a specific permission
final hasPermissionProvider = Provider.family<bool, String>((ref, permission) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return false;
  if (user.isSuperAdmin) return true;

  final permissions = ref.watch(permissionsProvider);
  return permissions.contains(permission);
});

/// Check if user can access a specific product
final canAccessProductProvider = Provider.family<bool, String>((
  ref,
  productId,
) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return false;
  if (user.isSuperAdmin) return true;

  return user.allowedProducts.contains(productId);
});

/// Permission helper class for use in widgets
class PermissionHelper {
  PermissionHelper(this._ref);

  final WidgetRef _ref;

  /// Check if user has permission
  bool canAccess(String permission) {
    return _ref.read(hasPermissionProvider(permission));
  }

  /// Check multiple permissions (any)
  bool canAccessAny(List<String> permissions) {
    return permissions.any(canAccess);
  }

  /// Check multiple permissions (all)
  bool canAccessAll(List<String> permissions) {
    return permissions.every(canAccess);
  }

  /// Check product access
  bool canAccessProduct(String productId) {
    return _ref.read(canAccessProductProvider(productId));
  }
}

/// Extension for easy permission checking in widgets
extension PermissionRef on WidgetRef {
  PermissionHelper get permissions => PermissionHelper(this);
}
