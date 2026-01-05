import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/audit_log_model.dart';
import 'package:techwareafricaadimn/data/repositories/audit_log_repository.dart';

/// Audit log repository provider
final auditLogRepositoryProvider = Provider<AuditLogRepository>((ref) {
  return AuditLogRepository();
});

/// Audit log filter provider
final auditLogFilterProvider = StateProvider<AuditLogFilter>((ref) {
  return const AuditLogFilter();
});

/// Audit logs list provider
final auditLogsProvider = FutureProvider<List<AuditLogModel>>((ref) async {
  final repository = ref.watch(auditLogRepositoryProvider);
  final filter = ref.watch(auditLogFilterProvider);

  return repository.getAuditLogs(filter: filter);
});

/// Audit log count provider
final auditLogCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(auditLogRepositoryProvider);
  final filter = ref.watch(auditLogFilterProvider);

  return repository.getAuditLogCount(filter: filter);
});

/// Audit logs notifier for managing audit log state
class AuditLogsNotifier extends StateNotifier<AsyncValue<List<AuditLogModel>>> {
  final AuditLogRepository _repository;
  final Ref _ref;
  int _currentPage = 0;
  static const int _pageSize = 50;
  bool _hasMore = true;

  AuditLogsNotifier(this._repository, this._ref)
    : super(const AsyncValue.loading()) {
    loadLogs();
  }

  bool get hasMore => _hasMore;
  int get currentPage => _currentPage;

  Future<void> loadLogs() async {
    state = const AsyncValue.loading();
    _currentPage = 0;
    _hasMore = true;

    try {
      final filter = _ref.read(auditLogFilterProvider);
      final logs = await _repository.getAuditLogs(
        filter: filter,
        limit: _pageSize,
        offset: 0,
      );
      _hasMore = logs.length >= _pageSize;
      state = AsyncValue.data(logs);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> loadMore() async {
    if (!_hasMore || state.isLoading) return;

    final currentLogs = state.valueOrNull ?? [];
    _currentPage++;

    try {
      final filter = _ref.read(auditLogFilterProvider);
      final newLogs = await _repository.getAuditLogs(
        filter: filter,
        limit: _pageSize,
        offset: _currentPage * _pageSize,
      );

      _hasMore = newLogs.length >= _pageSize;
      state = AsyncValue.data([...currentLogs, ...newLogs]);
    } catch (e, stack) {
      _currentPage--;
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> refresh() async {
    await loadLogs();
  }

  void setFilter(AuditLogFilter filter) {
    _ref.read(auditLogFilterProvider.notifier).state = filter;
    loadLogs();
  }

  void clearFilter() {
    _ref.read(auditLogFilterProvider.notifier).state = const AuditLogFilter();
    loadLogs();
  }

  Future<String> exportToCsv() async {
    final filter = _ref.read(auditLogFilterProvider);
    return _repository.exportToCsv(filter: filter);
  }
}

/// Audit logs notifier provider
final auditLogsNotifierProvider =
    StateNotifierProvider<AuditLogsNotifier, AsyncValue<List<AuditLogModel>>>((
      ref,
    ) {
      final repository = ref.watch(auditLogRepositoryProvider);
      return AuditLogsNotifier(repository, ref);
    });

/// Log action helper provider - use this to log actions from anywhere
final logActionProvider =
    Provider<
      Future<void> Function({
        required String action,
        required String entityType,
        String? entityId,
        String? entityName,
        String? description,
        Map<String, dynamic>? oldValues,
        Map<String, dynamic>? newValues,
      })
    >((ref) {
      final repository = ref.watch(auditLogRepositoryProvider);
      return ({
        required String action,
        required String entityType,
        String? entityId,
        String? entityName,
        String? description,
        Map<String, dynamic>? oldValues,
        Map<String, dynamic>? newValues,
      }) async {
        await repository.logAction(
          action: action,
          entityType: entityType,
          entityId: entityId,
          entityName: entityName,
          description: description,
          oldValues: oldValues,
          newValues: newValues,
        );
      };
    });
