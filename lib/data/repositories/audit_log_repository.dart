import 'package:techwareafricaadimn/data/models/audit_log_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for audit logs
class AuditLogRepository {
  AuditLogRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;
  static const String _tableName = 'audit_logs';

  /// Get all audit logs with optional filtering
  Future<List<AuditLogModel>> getAuditLogs({
    AuditLogFilter? filter,
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      var query = _supabase.from(_tableName).select();

      // Apply filters
      if (filter != null) {
        if (filter.userId != null) {
          query = query.eq('user_id', filter.userId!);
        }
        if (filter.action != null) {
          query = query.eq('action', filter.action!);
        }
        if (filter.entityType != null) {
          query = query.eq('entity_type', filter.entityType!);
        }
        if (filter.entityId != null) {
          query = query.eq('entity_id', filter.entityId!);
        }
        if (filter.fromDate != null) {
          query = query.gte('created_at', filter.fromDate!.toIso8601String());
        }
        if (filter.toDate != null) {
          query = query.lte('created_at', filter.toDate!.toIso8601String());
        }
        if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
          query = query.or(
            'description.ilike.%${filter.searchQuery}%,'
            'entity_name.ilike.%${filter.searchQuery}%,'
            'user_name.ilike.%${filter.searchQuery}%',
          );
        }
      }

      final data = await query
          .order('created_at', ascending: false)
          .range(offset, offset + limit - 1);

      return (data as List<dynamic>)
          .map((json) => AuditLogModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching audit logs: $e');
      // Return empty list if table doesn't exist yet
      return [];
    }
  }

  /// Get a single audit log by ID
  Future<AuditLogModel?> getAuditLog(String id) async {
    try {
      final data = await _supabase
          .from(_tableName)
          .select()
          .eq('id', id)
          .maybeSingle();

      if (data == null) return null;
      return AuditLogModel.fromJson(data);
    } catch (e) {
      print('Error fetching audit log: $e');
      return null;
    }
  }

  /// Log an action
  Future<void> logAction({
    required String action,
    required String entityType,
    String? entityId,
    String? entityName,
    String? description,
    Map<String, dynamic>? oldValues,
    Map<String, dynamic>? newValues,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final user = _supabase.currentUser;

      await _supabase.from(_tableName).insert({
        'user_id': user?.id,
        'user_name': user?.userMetadata?['full_name'],
        'user_email': user?.email,
        'action': action,
        'entity_type': entityType,
        'entity_id': entityId,
        'entity_name': entityName,
        'description': description,
        'old_values': oldValues,
        'new_values': newValues,
        'metadata': metadata,
        'created_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (e) {
      print('Error logging action: $e');
      // Don't rethrow - logging should not break the main operation
    }
  }

  /// Log a create action
  Future<void> logCreate({
    required String entityType,
    required String entityId,
    required String entityName,
    Map<String, dynamic>? newValues,
  }) async {
    await logAction(
      action: 'create',
      entityType: entityType,
      entityId: entityId,
      entityName: entityName,
      description: 'Created $entityType: $entityName',
      newValues: newValues,
    );
  }

  /// Log an update action
  Future<void> logUpdate({
    required String entityType,
    required String entityId,
    required String entityName,
    Map<String, dynamic>? oldValues,
    Map<String, dynamic>? newValues,
  }) async {
    await logAction(
      action: 'update',
      entityType: entityType,
      entityId: entityId,
      entityName: entityName,
      description: 'Updated $entityType: $entityName',
      oldValues: oldValues,
      newValues: newValues,
    );
  }

  /// Log a delete action
  Future<void> logDelete({
    required String entityType,
    required String entityId,
    required String entityName,
    Map<String, dynamic>? oldValues,
  }) async {
    await logAction(
      action: 'delete',
      entityType: entityType,
      entityId: entityId,
      entityName: entityName,
      description: 'Deleted $entityType: $entityName',
      oldValues: oldValues,
    );
  }

  /// Log a login action
  Future<void> logLogin() async {
    await logAction(
      action: 'login',
      entityType: 'auth',
      description: 'User logged in',
    );
  }

  /// Log a logout action
  Future<void> logLogout() async {
    await logAction(
      action: 'logout',
      entityType: 'auth',
      description: 'User logged out',
    );
  }

  /// Get audit log count
  Future<int> getAuditLogCount({AuditLogFilter? filter}) async {
    try {
      var query = _supabase.from(_tableName).select('id');

      if (filter != null) {
        if (filter.userId != null) {
          query = query.eq('user_id', filter.userId!);
        }
        if (filter.action != null) {
          query = query.eq('action', filter.action!);
        }
        if (filter.entityType != null) {
          query = query.eq('entity_type', filter.entityType!);
        }
      }

      final data = await query.count();
      return data.count;
    } catch (e) {
      print('Error getting audit log count: $e');
      return 0;
    }
  }

  /// Get action types for filter dropdown
  List<String> getActionTypes() {
    return [
      'create',
      'update',
      'delete',
      'login',
      'logout',
      'view',
      'export',
      'import',
      'activate',
      'deactivate',
      'cancel',
      'renew',
      'impersonate',
    ];
  }

  /// Get entity types for filter dropdown
  List<String> getEntityTypes() {
    return [
      'product',
      'client',
      'user',
      'subscription',
      'setting',
      'report',
      'auth',
      'system',
    ];
  }

  /// Export audit logs to CSV format
  Future<String> exportToCsv({AuditLogFilter? filter, int limit = 1000}) async {
    final logs = await getAuditLogs(filter: filter, limit: limit);

    final buffer = StringBuffer();
    buffer.writeln(
      'ID,User,Email,Action,Entity Type,Entity Name,Description,Created At',
    );

    for (final log in logs) {
      buffer.writeln(
        '"${log.id}","${log.userName ?? ''}","${log.userEmail ?? ''}","${log.action}",'
        '"${log.entityType}","${log.entityName ?? ''}","${log.description ?? ''}","${log.createdAt.toIso8601String()}"',
      );
    }

    return buffer.toString();
  }
}
