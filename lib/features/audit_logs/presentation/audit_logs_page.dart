import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/data/models/audit_log_model.dart';
import 'package:techwareafricaadimn/state/audit_log_provider.dart';

/// Audit logs page for tracking all admin actions
class AuditLogsPage extends ConsumerStatefulWidget {
  const AuditLogsPage({super.key});

  @override
  ConsumerState<AuditLogsPage> createState() => _AuditLogsPageState();
}

class _AuditLogsPageState extends ConsumerState<AuditLogsPage> {
  final _searchController = TextEditingController();
  String? _selectedAction;
  String? _selectedEntityType;
  DateTimeRange? _dateRange;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logsAsync = ref.watch(auditLogsNotifierProvider);
    final repository = ref.watch(auditLogRepositoryProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            PageHeader(
              title: 'Audit Logs',
              subtitle: 'Track all admin actions and changes',
              breadcrumbs: const ['Dashboard', 'Audit Logs'],
              actions: [
                OutlinedButton.icon(
                  onPressed: () =>
                      ref.read(auditLogsNotifierProvider.notifier).refresh(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () => _exportLogs(context),
                  icon: const Icon(Icons.download),
                  label: const Text('Export CSV'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Filters row
            Row(
              children: [
                // Search
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search logs...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                _applyFilters();
                              },
                            )
                          : null,
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                    ),
                    onSubmitted: (_) => _applyFilters(),
                  ),
                ),
                const SizedBox(width: 16),

                // Action filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedAction,
                    decoration: const InputDecoration(
                      labelText: 'Action',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Actions'),
                      ),
                      ...repository.getActionTypes().map(
                        (action) => DropdownMenuItem(
                          value: action,
                          child: Text(action.toUpperCase()),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedAction = value);
                      _applyFilters();
                    },
                  ),
                ),
                const SizedBox(width: 16),

                // Entity type filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedEntityType,
                    decoration: const InputDecoration(
                      labelText: 'Entity Type',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Types'),
                      ),
                      ...repository.getEntityTypes().map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(type.toUpperCase()),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedEntityType = value);
                      _applyFilters();
                    },
                  ),
                ),
                const SizedBox(width: 16),

                // Date range picker
                OutlinedButton.icon(
                  onPressed: () => _selectDateRange(context),
                  icon: const Icon(Icons.date_range),
                  label: Text(
                    _dateRange != null
                        ? '${DateFormat.MMMd().format(_dateRange!.start)} - ${DateFormat.MMMd().format(_dateRange!.end)}'
                        : 'Date Range',
                  ),
                ),
                if (_dateRange != null) ...[
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      setState(() => _dateRange = null);
                      _applyFilters();
                    },
                    tooltip: 'Clear date range',
                  ),
                ],
                const SizedBox(width: 16),

                // Clear all filters
                if (_hasActiveFilters)
                  TextButton.icon(
                    onPressed: _clearFilters,
                    icon: const Icon(Icons.filter_alt_off),
                    label: const Text('Clear Filters'),
                  ),
              ],
            ),
            const SizedBox(height: 24),

            // Logs table
            Expanded(
              child: logsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text('Error loading logs: $error'),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () => ref
                            .read(auditLogsNotifierProvider.notifier)
                            .refresh(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                data: (logs) {
                  if (logs.isEmpty) {
                    return const EmptyState(
                      icon: Icons.history,
                      title: 'No Audit Logs',
                      message:
                          'No activity has been recorded yet.\nActions will appear here as they occur.',
                    );
                  }

                  return Card(
                    child: DataTable2(
                      columnSpacing: 16,
                      horizontalMargin: 16,
                      minWidth: 900,
                      columns: const [
                        DataColumn2(label: Text('Time'), size: ColumnSize.S),
                        DataColumn2(label: Text('User'), size: ColumnSize.M),
                        DataColumn2(label: Text('Action'), size: ColumnSize.S),
                        DataColumn2(label: Text('Entity'), size: ColumnSize.M),
                        DataColumn2(
                          label: Text('Description'),
                          size: ColumnSize.L,
                        ),
                        DataColumn2(label: Text('Details'), size: ColumnSize.S),
                      ],
                      rows: logs.map((log) => _buildLogRow(log)).toList(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool get _hasActiveFilters =>
      _searchController.text.isNotEmpty ||
      _selectedAction != null ||
      _selectedEntityType != null ||
      _dateRange != null;

  void _applyFilters() {
    ref
        .read(auditLogsNotifierProvider.notifier)
        .setFilter(
          AuditLogFilter(
            searchQuery: _searchController.text.isNotEmpty
                ? _searchController.text
                : null,
            action: _selectedAction,
            entityType: _selectedEntityType,
            fromDate: _dateRange?.start,
            toDate: _dateRange?.end,
          ),
        );
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _selectedAction = null;
      _selectedEntityType = null;
      _dateRange = null;
    });
    ref.read(auditLogsNotifierProvider.notifier).clearFilter();
  }

  Future<void> _selectDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: _dateRange,
    );

    if (picked != null) {
      setState(() => _dateRange = picked);
      _applyFilters();
    }
  }

  Future<void> _exportLogs(BuildContext context) async {
    try {
      final csv = await ref
          .read(auditLogsNotifierProvider.notifier)
          .exportToCsv();
      await Clipboard.setData(ClipboardData(text: csv));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('CSV data copied to clipboard')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error exporting: $e')));
      }
    }
  }

  DataRow _buildLogRow(AuditLogModel log) {
    return DataRow(
      cells: [
        // Time
        DataCell(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat.Hm().format(log.createdAt),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                DateFormat.MMMd().format(log.createdAt),
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),

        // User
        DataCell(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                log.userName ?? 'System',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              if (log.userEmail != null)
                Text(
                  log.userEmail!,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
            ],
          ),
        ),

        // Action
        DataCell(_ActionBadge(action: log.actionType)),

        // Entity
        DataCell(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _EntityTypeBadge(entityType: log.entityTypeEnum),
              if (log.entityName != null)
                Text(
                  log.entityName!,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),

        // Description
        DataCell(Text(log.description ?? '-', overflow: TextOverflow.ellipsis)),

        // Details
        DataCell(
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showLogDetails(context, log),
            tooltip: 'View details',
          ),
        ),
      ],
    );
  }

  void _showLogDetails(BuildContext context, AuditLogModel log) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            _ActionBadge(action: log.actionType),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                log.entityName ?? log.entityType.toUpperCase(),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _DetailRow(label: 'Log ID', value: log.id),
                _DetailRow(
                  label: 'Time',
                  value: DateFormat.yMMMd().add_Hms().format(log.createdAt),
                ),
                _DetailRow(label: 'User', value: log.userName ?? 'System'),
                if (log.userEmail != null)
                  _DetailRow(label: 'Email', value: log.userEmail!),
                _DetailRow(label: 'Action', value: log.action.toUpperCase()),
                _DetailRow(
                  label: 'Entity Type',
                  value: log.entityType.toUpperCase(),
                ),
                if (log.entityId != null)
                  _DetailRow(label: 'Entity ID', value: log.entityId!),
                if (log.description != null)
                  _DetailRow(label: 'Description', value: log.description!),
                if (log.ipAddress != null)
                  _DetailRow(label: 'IP Address', value: log.ipAddress!),
                if (log.oldValues != null && log.oldValues!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Old Values:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SelectableText(
                      log.oldValues.toString(),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
                if (log.newValues != null && log.newValues!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'New Values:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SelectableText(
                      log.newValues.toString(),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

/// Detail row widget
class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

/// Action badge widget
class _ActionBadge extends StatelessWidget {
  final AuditAction action;

  const _ActionBadge({required this.action});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (action) {
      case AuditAction.create:
        color = Colors.green;
        icon = Icons.add_circle;
        break;
      case AuditAction.update:
        color = Colors.blue;
        icon = Icons.edit;
        break;
      case AuditAction.delete:
        color = Colors.red;
        icon = Icons.delete;
        break;
      case AuditAction.login:
        color = Colors.teal;
        icon = Icons.login;
        break;
      case AuditAction.logout:
        color = Colors.grey;
        icon = Icons.logout;
        break;
      case AuditAction.view:
        color = Colors.purple;
        icon = Icons.visibility;
        break;
      case AuditAction.export:
        color = Colors.orange;
        icon = Icons.download;
        break;
      case AuditAction.activate:
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      case AuditAction.deactivate:
        color = Colors.orange;
        icon = Icons.block;
        break;
      case AuditAction.cancel:
        color = Colors.red;
        icon = Icons.cancel;
        break;
      case AuditAction.renew:
        color = Colors.green;
        icon = Icons.refresh;
        break;
      case AuditAction.impersonate:
        color = Colors.deepPurple;
        icon = Icons.person_pin;
        break;
      default:
        color = Colors.grey;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            action.name.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Entity type badge widget
class _EntityTypeBadge extends StatelessWidget {
  final AuditEntityType entityType;

  const _EntityTypeBadge({required this.entityType});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (entityType) {
      case AuditEntityType.product:
        color = AppColors.primary;
        icon = Icons.inventory_2;
        break;
      case AuditEntityType.client:
        color = Colors.blue;
        icon = Icons.business;
        break;
      case AuditEntityType.user:
        color = Colors.purple;
        icon = Icons.person;
        break;
      case AuditEntityType.subscription:
        color = Colors.green;
        icon = Icons.subscriptions;
        break;
      case AuditEntityType.setting:
        color = Colors.grey;
        icon = Icons.settings;
        break;
      case AuditEntityType.auth:
        color = Colors.teal;
        icon = Icons.security;
        break;
      default:
        color = Colors.grey;
        icon = Icons.computer;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            entityType.name.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
