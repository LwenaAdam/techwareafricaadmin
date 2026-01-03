import 'package:flutter/material.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';

/// Status chip with color coding
class StatusChip extends StatelessWidget {
  const StatusChip({
    required this.label,
    super.key,
    this.status,
    this.color,
    this.icon,
  });

  final String label;
  final StatusType? status;
  final Color? color;
  final IconData? icon;

  Color get _color {
    if (color != null) return color!;
    switch (status) {
      case StatusType.active:
        return AppColors.success;
      case StatusType.inactive:
        return AppColors.grey500;
      case StatusType.suspended:
        return AppColors.error;
      case StatusType.pending:
        return AppColors.warning;
      case StatusType.info:
        return AppColors.info;
      case null:
        return AppColors.grey500;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: _color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _color,
            ),
          ),
        ],
      ),
    );
  }
}

enum StatusType { active, inactive, suspended, pending, info }

/// Role badge
class RoleBadge extends StatelessWidget {
  const RoleBadge({
    required this.role,
    super.key,
    this.size = RoleBadgeSize.medium,
  });

  final String role;
  final RoleBadgeSize size;

  Color get _color {
    switch (role.toLowerCase()) {
      case 'super_admin':
      case 'super admin':
        return AppColors.error;
      case 'admin':
        return AppColors.accent;
      case 'support':
        return AppColors.info;
      case 'billing':
        return AppColors.success;
      case 'employee':
        return AppColors.grey600;
      default:
        return AppColors.grey500;
    }
  }

  double get _fontSize {
    switch (size) {
      case RoleBadgeSize.small:
        return 10;
      case RoleBadgeSize.medium:
        return 12;
      case RoleBadgeSize.large:
        return 14;
    }
  }

  EdgeInsets get _padding {
    switch (size) {
      case RoleBadgeSize.small:
        return const EdgeInsets.symmetric(horizontal: 6, vertical: 2);
      case RoleBadgeSize.medium:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      case RoleBadgeSize.large:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        role.replaceAll('_', ' ').toUpperCase(),
        style: TextStyle(
          fontSize: _fontSize,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
      ),
    );
  }
}

enum RoleBadgeSize { small, medium, large }
