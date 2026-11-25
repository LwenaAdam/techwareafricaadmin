import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:techwareafricaadimn/data/models/sms_gateway_models.dart';
import 'package:techwareafricaadimn/state/sms_gateway_provider.dart';

/// SMS Gateway Pro Admin Management Page
class SmsGatewayAdminPage extends ConsumerStatefulWidget {
  const SmsGatewayAdminPage({super.key});

  @override
  ConsumerState<SmsGatewayAdminPage> createState() => _SmsGatewayAdminPageState();
}

class _SmsGatewayAdminPageState extends ConsumerState<SmsGatewayAdminPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _senderIdSearch = '';
  String _paymentSearch = '';
  String _quotaSearch = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _refreshAll() {
    ref.invalidate(senderIdRequestsProvider);
    ref.invalidate(pendingSenderIdCountProvider);
    ref.invalidate(smsPaymentsProvider);
    ref.invalidate(smsTenantQuotasProvider);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final pendingCountAsync = ref.watch(pendingSenderIdCountProvider);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.sms_rounded,
                            color: colorScheme.onPrimaryContainer,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SMS Gateway Pro',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Sender ID approvals, Palm Pesa payments, and client credit quotas',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                FilledButton.tonalIcon(
                  onPressed: _refreshAll,
                  icon: const Icon(Icons.refresh, size: 20),
                  label: const Text('Refresh'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Tab navigation
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: colorScheme.outlineVariant, width: 1),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: colorScheme.primary,
                unselectedLabelColor: colorScheme.onSurfaceVariant,
                indicatorColor: colorScheme.primary,
                indicatorWeight: 3,
                tabs: [
                  Tab(
                    child: Row(
                      children: [
                        const Icon(Icons.verified_user_outlined, size: 18),
                        const SizedBox(width: 8),
                        const Text('Sender ID Requests'),
                        const SizedBox(width: 8),
                        pendingCountAsync.when(
                          data: (count) => count > 0
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.shade700,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '$count',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                          loading: () => const SizedBox.shrink(),
                          error: (_, __) => const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                  const Tab(
                    child: Row(
                      children: [
                        Icon(Icons.payments_outlined, size: 18),
                        SizedBox(width: 8),
                        Text('Payments & Transactions'),
                      ],
                    ),
                  ),
                  const Tab(
                    child: Row(
                      children: [
                        Icon(Icons.tune_outlined, size: 18),
                        SizedBox(width: 8),
                        Text('Client Quotas & Credits'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildSenderIdRequestsTab(theme, colorScheme),
                  _buildPaymentsTab(theme, colorScheme),
                  _buildQuotasTab(theme, colorScheme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // TAB 1: SENDER ID REQUESTS
  // ==========================================
  Widget _buildSenderIdRequestsTab(ThemeData theme, ColorScheme colorScheme) {
    final requestsAsync = ref.watch(senderIdRequestsProvider);
    final statusFilter = ref.watch(senderIdStatusFilterProvider);

    return Column(
      children: [
        // Filter toolbar
        Card(
          elevation: 0,
          color: colorScheme.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search by Sender ID, business name, phone...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      isDense: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    onChanged: (val) => setState(() => _senderIdSearch = val),
                  ),
                ),
                const SizedBox(width: 16),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'all', label: Text('All')),
                    ButtonSegment(value: 'pending', label: Text('Pending')),
                    ButtonSegment(value: 'approved', label: Text('Approved')),
                    ButtonSegment(value: 'rejected', label: Text('Rejected')),
                  ],
                  selected: {statusFilter},
                  onSelectionChanged: (val) {
                    ref.read(senderIdStatusFilterProvider.notifier).state = val.first;
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Requests Table
        Expanded(
          child: requestsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(
              child: Text('Failed to load requests: $err', style: TextStyle(color: colorScheme.error)),
            ),
            data: (requests) {
              final query = _senderIdSearch.toLowerCase();
              final filtered = requests.where((r) {
                if (query.isEmpty) return true;
                return r.senderId.toLowerCase().contains(query) ||
                    r.businessName.toLowerCase().contains(query) ||
                    r.contactPhone.toLowerCase().contains(query);
              }).toList();

              if (filtered.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox_outlined, size: 48, color: colorScheme.outline),
                      const SizedBox(height: 12),
                      Text('No sender ID requests found', style: theme.textTheme.titleMedium),
                    ],
                  ),
                );
              }

              return Card(
                clipBehavior: Clip.antiAlias,
                child: DataTable2(
                  columnSpacing: 16,
                  horizontalMargin: 16,
                  minWidth: 900,
                  columns: const [
                    DataColumn2(label: Text('Sender ID'), fixedWidth: 140),
                    DataColumn2(label: Text('Business Name'), size: ColumnSize.L),
                    DataColumn2(label: Text('Purpose')),
                    DataColumn2(label: Text('Contact Phone'), fixedWidth: 140),
                    DataColumn2(label: Text('Status'), fixedWidth: 120),
                    DataColumn2(label: Text('Created'), fixedWidth: 110),
                    DataColumn2(label: Text('Actions'), fixedWidth: 160),
                  ],
                  rows: filtered.map((req) {
                    return DataRow2(
                      cells: [
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              req.senderId,
                              style: TextStyle(
                                fontFamily: 'monospace',
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                        DataCell(Text(req.businessName, overflow: TextOverflow.ellipsis)),
                        DataCell(Text(req.purpose, overflow: TextOverflow.ellipsis)),
                        DataCell(Text(req.contactPhone)),
                        DataCell(_buildStatusBadge(req.status)),
                        DataCell(Text(DateFormat('yyyy-MM-dd').format(req.createdAt))),
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                icon: const Icon(Icons.info_outline, size: 20),
                                tooltip: 'View Details',
                                onPressed: () => _showRequestDetailsDialog(context, req),
                              ),
                              if (req.isPending) ...[
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(Icons.check_circle_outline, color: Colors.green, size: 22),
                                  tooltip: 'Approve',
                                  onPressed: () => _showApproveDialog(context, req),
                                ),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  icon: Icon(Icons.cancel_outlined, color: colorScheme.error, size: 22),
                                  tooltip: 'Reject',
                                  onPressed: () => _showRejectDialog(context, req),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ==========================================
  // TAB 2: PAYMENTS & TRANSACTIONS
  // ==========================================
  Widget _buildPaymentsTab(ThemeData theme, ColorScheme colorScheme) {
    final paymentsAsync = ref.watch(smsPaymentsProvider);

    return paymentsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(
        child: Text('Failed to load payments: $err', style: TextStyle(color: colorScheme.error)),
      ),
      data: (payments) {
        final totalRevenue = payments
            .where((p) => p.isCompleted)
            .fold(0.0, (sum, p) => sum + p.amount);

        final completedCount = payments.where((p) => p.isCompleted).length;
        final pendingCount = payments.where((p) => !p.isCompleted).length;

        final query = _paymentSearch.toLowerCase();
        final filtered = payments.where((p) {
          if (query.isEmpty) return true;
          return p.transactionId.toLowerCase().contains(query) ||
              p.phoneNumber.toLowerCase().contains(query) ||
              p.planName.toLowerCase().contains(query);
        }).toList();

        return Column(
          children: [
            // KPI Summary
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: colorScheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total Revenue (TZS)', style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 13)),
                          const SizedBox(height: 6),
                          Text(
                            'TZS ${NumberFormat('#,###').format(totalRevenue)}',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    color: Colors.green.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Completed Payments', style: TextStyle(color: Colors.green.shade800, fontSize: 13)),
                          const SizedBox(height: 6),
                          Text(
                            '$completedCount',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    color: Colors.amber.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Pending / Processing', style: TextStyle(color: Colors.amber.shade900, fontSize: 13)),
                          const SizedBox(height: 6),
                          Text(
                            '$pendingCount',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Search bar
            Card(
              elevation: 0,
              color: colorScheme.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by Transaction ID, phone number, plan...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    isDense: true,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  onChanged: (val) => setState(() => _paymentSearch = val),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Transactions Table
            Expanded(
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: DataTable2(
                  columnSpacing: 16,
                  horizontalMargin: 16,
                  minWidth: 850,
                  columns: const [
                    DataColumn2(label: Text('Transaction ID'), size: ColumnSize.L),
                    DataColumn2(label: Text('Phone'), fixedWidth: 140),
                    DataColumn2(label: Text('Plan / Product')),
                    DataColumn2(label: Text('Amount (TZS)'), fixedWidth: 140),
                    DataColumn2(label: Text('Status'), fixedWidth: 110),
                    DataColumn2(label: Text('Credited'), fixedWidth: 100),
                    DataColumn2(label: Text('Date'), fixedWidth: 150),
                  ],
                  rows: filtered.map((pay) {
                    return DataRow2(
                      cells: [
                        DataCell(
                          Text(
                            pay.transactionId,
                            style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w600),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        DataCell(Text(pay.phoneNumber)),
                        DataCell(Text(pay.planName, overflow: TextOverflow.ellipsis)),
                        DataCell(
                          Text(
                            'TZS ${NumberFormat('#,###').format(pay.amount)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataCell(_buildStatusBadge(pay.status)),
                        DataCell(
                          pay.isCredited
                              ? const Icon(Icons.check_circle, color: Colors.green, size: 18)
                              : const Icon(Icons.pending_outlined, color: Colors.grey, size: 18),
                        ),
                        DataCell(Text(DateFormat('yyyy-MM-dd HH:mm').format(pay.createdAt))),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // TAB 3: CLIENT QUOTAS & CREDITS
  // ==========================================
  Widget _buildQuotasTab(ThemeData theme, ColorScheme colorScheme) {
    final quotasAsync = ref.watch(smsTenantQuotasProvider);

    return quotasAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(
        child: Text('Failed to load client quotas: $err', style: TextStyle(color: colorScheme.error)),
      ),
      data: (quotas) {
        final query = _quotaSearch.toLowerCase();
        final filtered = quotas.where((q) {
          if (query.isEmpty) return true;
          return (q.tenantName?.toLowerCase().contains(query) ?? false) ||
              q.tenantId.toLowerCase().contains(query) ||
              q.planType.toLowerCase().contains(query);
        }).toList();

        return Column(
          children: [
            Card(
              elevation: 0,
              color: colorScheme.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by client name, tenant ID, plan...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    isDense: true,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  onChanged: (val) => setState(() => _quotaSearch = val),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: DataTable2(
                  columnSpacing: 16,
                  horizontalMargin: 16,
                  minWidth: 800,
                  columns: const [
                    DataColumn2(label: Text('Client / Tenant'), size: ColumnSize.L),
                    DataColumn2(label: Text('Plan'), fixedWidth: 120),
                    DataColumn2(label: Text('Monthly Quota'), fixedWidth: 140),
                    DataColumn2(label: Text('Daily Quota'), fixedWidth: 120),
                    DataColumn2(label: Text('Bulk SMS'), fixedWidth: 110),
                    DataColumn2(label: Text('Actions'), fixedWidth: 120),
                  ],
                  rows: filtered.map((quota) {
                    return DataRow2(
                      cells: [
                        DataCell(
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                quota.tenantName ?? 'Tenant ${quota.tenantId.substring(0, 8)}...',
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              Text(
                                quota.tenantId,
                                style: TextStyle(fontSize: 11, color: colorScheme.outline, fontFamily: 'monospace'),
                              ),
                            ],
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              quota.planType.toUpperCase(),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            '${NumberFormat('#,###').format(quota.monthlyQuota)} SMS',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataCell(Text('${NumberFormat('#,###').format(quota.dailyQuota)} SMS')),
                        DataCell(
                          Icon(
                            quota.enableBulkSms ? Icons.check_circle : Icons.cancel,
                            color: quota.enableBulkSms ? Colors.green : Colors.grey,
                            size: 18,
                          ),
                        ),
                        DataCell(
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                            ),
                            onPressed: () => _showEditQuotaDialog(context, quota),
                            child: const Text('Edit Quota'),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // HELPER WIDGETS & DIALOGS
  // ==========================================
  Widget _buildStatusBadge(String status) {
    Color bg;
    Color fg;
    switch (status.toLowerCase()) {
      case 'approved':
      case 'active':
      case 'completed':
        bg = Colors.green.shade100;
        fg = Colors.green.shade800;
        break;
      case 'rejected':
      case 'failed':
        bg = Colors.red.shade100;
        fg = Colors.red.shade800;
        break;
      case 'pending':
      default:
        bg = Colors.amber.shade100;
        fg = Colors.amber.shade900;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: fg),
      ),
    );
  }

  void _showRequestDetailsDialog(BuildContext context, SenderIdRequest req) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Sender ID Details: ${req.senderId}'),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _detailRow('Business Name:', req.businessName),
              _detailRow('Sender ID:', req.senderId),
              _detailRow('Contact Phone:', req.contactPhone),
              _detailRow('Status:', req.status.toUpperCase()),
              _detailRow('Created:', DateFormat('yyyy-MM-dd HH:mm').format(req.createdAt)),
              const Divider(height: 24),
              const Text('Purpose of Use:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(req.purpose),
              if (req.adminNotes != null && req.adminNotes!.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Text('Admin Notes:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(req.adminNotes!, style: const TextStyle(color: Colors.blueGrey)),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 130, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showApproveDialog(BuildContext context, SenderIdRequest req) {
    final notesController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Approve Sender ID "${req.senderId}"?'),
        content: SizedBox(
          width: 450,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'This will whitelist "${req.senderId}" for business "${req.businessName}". The user can begin sending SMS with this custom header.',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Admin approval notes (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final success = await ref
                  .read(smsGatewayAdminRepositoryProvider)
                  .updateSenderIdStatus(
                    id: req.id,
                    status: 'approved',
                    adminNotes: notesController.text.trim(),
                  );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success ? 'Sender ID "${req.senderId}" approved successfully!' : 'Failed to approve Sender ID.'),
                    backgroundColor: success ? Colors.green : Colors.red,
                  ),
                );
              }
              _refreshAll();
            },
            child: const Text('Approve'),
          ),
        ],
      ),
    );
  }

  void _showRejectDialog(BuildContext context, SenderIdRequest req) {
    final notesController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Reject Sender ID "${req.senderId}"?'),
        content: SizedBox(
          width: 450,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Please provide the reason for rejection so the customer can correct and re-submit.',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Rejection Reason *',
                  hintText: 'e.g. Sender ID violates trademark / telecom formatting',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () async {
              if (notesController.text.trim().isEmpty) return;
              Navigator.pop(ctx);
              final success = await ref
                  .read(smsGatewayAdminRepositoryProvider)
                  .updateSenderIdStatus(
                    id: req.id,
                    status: 'rejected',
                    adminNotes: notesController.text.trim(),
                  );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success ? 'Sender ID rejected.' : 'Failed to reject.'),
                  ),
                );
              }
              _refreshAll();
            },
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  void _showEditQuotaDialog(BuildContext context, SmsTenantQuota quota) {
    final monthlyCtrl = TextEditingController(text: quota.monthlyQuota.toString());
    final dailyCtrl = TextEditingController(text: quota.dailyQuota.toString());
    var selectedPlan = quota.planType;
    var enableBulk = quota.enableBulkSms;

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Edit Quota: ${quota.tenantName ?? quota.tenantId}'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: monthlyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Monthly SMS Quota',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: dailyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Daily SMS Quota',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: selectedPlan,
                  decoration: const InputDecoration(
                    labelText: 'Plan Type',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'basic', child: Text('Basic (Free tier)')),
                    DropdownMenuItem(value: 'starter', child: Text('Starter (25k SMS)')),
                    DropdownMenuItem(value: 'pro', child: Text('Pro (100k SMS)')),
                    DropdownMenuItem(value: 'enterprise', child: Text('Enterprise (Unlimited)')),
                  ],
                  onChanged: (val) {
                    if (val != null) setDialogState(() => selectedPlan = val);
                  },
                ),
                const SizedBox(height: 14),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Enable Cloud Bulk SMS'),
                  value: enableBulk,
                  onChanged: (val) => setDialogState(() => enableBulk = val),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final monthly = int.tryParse(monthlyCtrl.text) ?? quota.monthlyQuota;
                final daily = int.tryParse(dailyCtrl.text) ?? quota.dailyQuota;
                Navigator.pop(ctx);

                final success = await ref.read(smsGatewayAdminRepositoryProvider).updateClientQuota(
                      tenantId: quota.tenantId,
                      monthlyQuota: monthly,
                      dailyQuota: daily,
                      planType: selectedPlan,
                      enableBulkSms: enableBulk,
                    );

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(success ? 'Client quota updated successfully!' : 'Failed to update quota.'),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                }
                _refreshAll();
              },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}
