import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

/// Notification types
enum NotificationType { info, success, warning, error, alert }

/// Notification priority
enum NotificationPriority { low, medium, high, critical }

/// Notification model
@freezed
class NotificationModel with _$NotificationModel {
  const NotificationModel._();

  const factory NotificationModel({
    required String id,
    required String title,
    required String message,
    @Default('info') String type,
    @Default('medium') String priority,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
    @JsonKey(name: 'is_dismissed') @Default(false) bool isDismissed,
    @JsonKey(name: 'action_url') String? actionUrl,
    @JsonKey(name: 'action_label') String? actionLabel,
    @JsonKey(name: 'entity_type') String? entityType,
    @JsonKey(name: 'entity_id') String? entityId,
    @JsonKey(name: 'user_id') String? userId,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  NotificationType get notificationType {
    switch (type.toLowerCase()) {
      case 'success':
        return NotificationType.success;
      case 'warning':
        return NotificationType.warning;
      case 'error':
        return NotificationType.error;
      case 'alert':
        return NotificationType.alert;
      default:
        return NotificationType.info;
    }
  }

  NotificationPriority get notificationPriority {
    switch (priority.toLowerCase()) {
      case 'low':
        return NotificationPriority.low;
      case 'high':
        return NotificationPriority.high;
      case 'critical':
        return NotificationPriority.critical;
      default:
        return NotificationPriority.medium;
    }
  }

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }
}

/// Notification preferences
@freezed
class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool emailNotifications,
    @Default(true) bool pushNotifications,
    @Default(true) bool subscriptionAlerts,
    @Default(true) bool securityAlerts,
    @Default(true) bool systemUpdates,
    @Default(true) bool clientActivity,
    @Default(true) bool userActivity,
    @Default('daily') String digestFrequency,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}
