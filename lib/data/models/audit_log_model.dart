import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_log_model.freezed.dart';
part 'audit_log_model.g.dart';

/// Audit log action types
enum AuditAction {
  create,
  update,
  delete,
  login,
  logout,
  view,
  export,
  import,
  activate,
  deactivate,
  cancel,
  renew,
  impersonate,
  other,
}

/// Audit log entity types
enum AuditEntityType {
  product,
  client,
  user,
  subscription,
  setting,
  report,
  auth,
  system,
}

/// Audit log model
@freezed
class AuditLogModel with _$AuditLogModel {
  const AuditLogModel._();

  const factory AuditLogModel({
    required String id,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    required String action,
    @JsonKey(name: 'entity_type') required String entityType,
    @JsonKey(name: 'entity_id') String? entityId,
    @JsonKey(name: 'entity_name') String? entityName,
    String? description,
    @JsonKey(name: 'old_values') Map<String, dynamic>? oldValues,
    @JsonKey(name: 'new_values') Map<String, dynamic>? newValues,
    @JsonKey(name: 'ip_address') String? ipAddress,
    @JsonKey(name: 'user_agent') String? userAgent,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AuditLogModel;

  factory AuditLogModel.fromJson(Map<String, dynamic> json) =>
      _$AuditLogModelFromJson(json);

  /// Get color for action type
  AuditAction get actionType {
    switch (action.toLowerCase()) {
      case 'create':
        return AuditAction.create;
      case 'update':
        return AuditAction.update;
      case 'delete':
        return AuditAction.delete;
      case 'login':
        return AuditAction.login;
      case 'logout':
        return AuditAction.logout;
      case 'view':
        return AuditAction.view;
      case 'export':
        return AuditAction.export;
      case 'import':
        return AuditAction.import;
      case 'activate':
        return AuditAction.activate;
      case 'deactivate':
        return AuditAction.deactivate;
      case 'cancel':
        return AuditAction.cancel;
      case 'renew':
        return AuditAction.renew;
      case 'impersonate':
        return AuditAction.impersonate;
      default:
        return AuditAction.other;
    }
  }

  AuditEntityType get entityTypeEnum {
    switch (entityType.toLowerCase()) {
      case 'product':
        return AuditEntityType.product;
      case 'client':
        return AuditEntityType.client;
      case 'user':
        return AuditEntityType.user;
      case 'subscription':
        return AuditEntityType.subscription;
      case 'setting':
        return AuditEntityType.setting;
      case 'report':
        return AuditEntityType.report;
      case 'auth':
        return AuditEntityType.auth;
      default:
        return AuditEntityType.system;
    }
  }
}

/// Audit log filter
@freezed
class AuditLogFilter with _$AuditLogFilter {
  const factory AuditLogFilter({
    String? userId,
    String? action,
    String? entityType,
    String? entityId,
    DateTime? fromDate,
    DateTime? toDate,
    String? searchQuery,
  }) = _AuditLogFilter;
}
