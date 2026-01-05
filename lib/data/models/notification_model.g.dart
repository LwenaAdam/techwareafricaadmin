// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationModelImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  message: json['message'] as String,
  type: json['type'] as String? ?? 'info',
  priority: json['priority'] as String? ?? 'medium',
  isRead: json['is_read'] as bool? ?? false,
  isDismissed: json['is_dismissed'] as bool? ?? false,
  actionUrl: json['action_url'] as String?,
  actionLabel: json['action_label'] as String?,
  entityType: json['entity_type'] as String?,
  entityId: json['entity_id'] as String?,
  userId: json['user_id'] as String?,
  metadata: json['metadata'] as Map<String, dynamic>?,
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$NotificationModelImplToJson(
  _$NotificationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'message': instance.message,
  'type': instance.type,
  'priority': instance.priority,
  'is_read': instance.isRead,
  'is_dismissed': instance.isDismissed,
  'action_url': instance.actionUrl,
  'action_label': instance.actionLabel,
  'entity_type': instance.entityType,
  'entity_id': instance.entityId,
  'user_id': instance.userId,
  'metadata': instance.metadata,
  'expires_at': instance.expiresAt?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
};

_$NotificationPreferencesImpl _$$NotificationPreferencesImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationPreferencesImpl(
  emailNotifications: json['emailNotifications'] as bool? ?? true,
  pushNotifications: json['pushNotifications'] as bool? ?? true,
  subscriptionAlerts: json['subscriptionAlerts'] as bool? ?? true,
  securityAlerts: json['securityAlerts'] as bool? ?? true,
  systemUpdates: json['systemUpdates'] as bool? ?? true,
  clientActivity: json['clientActivity'] as bool? ?? true,
  userActivity: json['userActivity'] as bool? ?? true,
  digestFrequency: json['digestFrequency'] as String? ?? 'daily',
);

Map<String, dynamic> _$$NotificationPreferencesImplToJson(
  _$NotificationPreferencesImpl instance,
) => <String, dynamic>{
  'emailNotifications': instance.emailNotifications,
  'pushNotifications': instance.pushNotifications,
  'subscriptionAlerts': instance.subscriptionAlerts,
  'securityAlerts': instance.securityAlerts,
  'systemUpdates': instance.systemUpdates,
  'clientActivity': instance.clientActivity,
  'userActivity': instance.userActivity,
  'digestFrequency': instance.digestFrequency,
};
