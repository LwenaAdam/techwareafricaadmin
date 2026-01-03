import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/core/constants/permission_constants.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/state/permissions_provider.dart';

/// Route guard widget that checks permissions
class PermissionGuard extends ConsumerWidget {
  const PermissionGuard({
    required this.permission,
    required this.child,
    super.key,
    this.fallback,
  });

  final String permission;
  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPermission = ref.watch(hasPermissionProvider(permission));

    if (!hasPermission) {
      return fallback ??
          AccessDenied(onGoBack: () => Navigator.of(context).maybePop());
    }

    return child;
  }
}

/// Guard for multiple permissions (requires all)
class MultiPermissionGuard extends ConsumerWidget {
  const MultiPermissionGuard({
    required this.permissions,
    required this.child,
    super.key,
    this.requireAll = true,
    this.fallback,
  });

  final List<String> permissions;
  final Widget child;
  final bool requireAll;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userPermissions = ref.watch(permissionsProvider);

    final hasAccess = requireAll
        ? permissions.every(userPermissions.contains)
        : permissions.any(userPermissions.contains);

    if (!hasAccess) {
      return fallback ??
          AccessDenied(onGoBack: () => Navigator.of(context).maybePop());
    }

    return child;
  }
}

/// Widget that shows/hides based on permission
class PermissionWidget extends ConsumerWidget {
  const PermissionWidget({
    required this.permission,
    required this.child,
    super.key,
    this.fallback,
  });

  final String permission;
  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPermission = ref.watch(hasPermissionProvider(permission));

    if (!hasPermission) {
      return fallback ?? const SizedBox.shrink();
    }

    return child;
  }
}

/// Super admin only guard
class SuperAdminGuard extends ConsumerWidget {
  const SuperAdminGuard({required this.child, super.key, this.fallback});

  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PermissionGuard(
      permission: Permissions.superAdminAccess,
      fallback: fallback,
      child: child,
    );
  }
}
