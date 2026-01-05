import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/state/state.dart';

/// Subscriptions management page with full CRUD operations
class SubscriptionsPage extends ConsumerStatefulWidget {
  const SubscriptionsPage({super.key});

  @override
  ConsumerState<SubscriptionsPage> createState() => _SubscriptionsPageState();
}

class _SubscriptionsPageState extends ConsumerState<SubscriptionsPage> {
  String _searchQuery = '';
  String _statusFilter = 'all';

  static const _statusOptions = [
    'all',
    'active',
    'cancelled',
    'expired',
    'pending',
  ];

  List<SubscriptionModel> _filterSubscriptions(
    List<SubscriptionModel> subscriptions,
  ) {
    var filtered = subscriptions;

    if (_statusFilter != 'all') {
      filtered = filtered.where((s) => s.status == _statusFilter).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (s) =>
                s.productId.toLowerCase().contains(query) ||
                s.clientId.toLowerCase().contains(query) ||
                s.planType.toLowerCase().contains(query) ||
                s.tenantId.toLowerCase().contains(query),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final subscriptionsAsync = ref.watch(subscriptionsProvider);
    final productsAsync = ref.watch(productsProvider);
    final clientsAsync = ref.watch(clientsProvider);
    final subscriptionNotifier = ref.read(
      subscriptionNotifierProvider.notifier,
    );
    final notifierState = ref.watch(subscriptionNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'Subscriptions',
              subtitle: 'Manage client subscriptions and billing',
              breadcrumbs: const ['Dashboard', 'Subscriptions'],
              actions: [
                ElevatedButton.icon(
                  onPressed: () => _showCreateSubscriptionDialog(
                    context,
                    subscriptionNotifier,
                    productsAsync.valueOrNull ?? [],
                    clientsAsync.valueOrNull ?? [],
                  ),
                  icon: const Icon(Icons.add_card),
                  label: const Text('New Subscription'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Filters row
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search subscriptions...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: colorScheme.surfaceContainerLow,
                    ),
                    onChanged: (value) => setState(() => _searchQuery = value),
                  ),
                ),
                const SizedBox(width: 16),
                DropdownMenu<String>(
                  initialSelection: 'all',
                  label: const Text('Status'),
                  onSelected: (value) =>
                      setState(() => _statusFilter = value ?? 'all'),
                  dropdownMenuEntries: _statusOptions
                      .map(
                        (s) => DropdownMenuEntry(
                          value: s,
                          label: s[0].toUpperCase() + s.substring(1),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () => ref.invalidate(subscriptionsProvider),
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh',
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Loading indicator for mutations
            if (notifierState.isLoading) const LinearProgressIndicator(),

            // Data table
            Expanded(
              child: subscriptionsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => ErrorState(
                  message: error.toString(),
                  onRetry: () => ref.invalidate(subscriptionsProvider),
                ),
                data: (subscriptions) {
                  final products = productsAsync.valueOrNull ?? [];
                  final clients = clientsAsync.valueOrNull ?? [];
                  final filteredSubscriptions = _filterSubscriptions(
                    subscriptions,
                  );

                  if (filteredSubscriptions.isEmpty) {
                    return EmptyState(
                      icon: Icons.subscriptions_outlined,
                      title: subscriptions.isEmpty
                          ? 'No Subscriptions Yet'
                          : 'No Matching Subscriptions',
                      message: subscriptions.isEmpty
                          ? 'Create your first subscription to get started.'
                          : 'Try adjusting your search or filters.',
                      actionLabel: subscriptions.isEmpty
                          ? 'Create Subscription'
                          : null,
                      onAction: subscriptions.isEmpty
                          ? () => _showCreateSubscriptionDialog(
                              context,
                              subscriptionNotifier,
                              products,
                              clients,
                            )
                          : null,
                    );
                  }

                  return Card(
                    child: DataTable2(
                      columnSpacing: 12,
                      horizontalMargin: 16,
                      minWidth: 1100,
                      headingRowColor: WidgetStateProperty.all(
                        colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.5,
                        ),
                      ),
                      columns: const [
                        DataColumn2(label: Text('Product'), size: ColumnSize.M),
                        DataColumn2(label: Text('Client'), size: ColumnSize.M),
                        DataColumn2(label: Text('Plan'), size: ColumnSize.S),
                        DataColumn2(label: Text('Status'), size: ColumnSize.S),
                        DataColumn2(label: Text('Started'), size: ColumnSize.S),
                        DataColumn2(label: Text('Expires'), size: ColumnSize.S),
                        DataColumn2(
                          label: Text('Actions'),
                          size: ColumnSize.S,
                          fixedWidth: 160,
                        ),
                      ],
                      rows: filteredSubscriptions.map((subscription) {
                        final product = products
                            .cast<ProductModel?>()
                            .firstWhere(
                              (p) => p?.id == subscription.productId,
                              orElse: () => null,
                            );
                        final client = clients.cast<ClientModel?>().firstWhere(
                          (c) => c?.id == subscription.clientId,
                          orElse: () => null,
                        );

                        return DataRow2(
                          cells: [
                            DataCell(
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      Icons.inventory_2,
                                      size: 18,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      product?.name ??
                                          subscription.productId.substring(
                                            0,
                                            8,
                                          ),
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DataCell(
                              Text(
                                client?.name ??
                                    subscription.clientId.substring(0, 8),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            DataCell(
                              _buildPlanChip(
                                subscription.planType,
                                colorScheme,
                              ),
                            ),
                            DataCell(
                              _buildStatusChip(
                                subscription.status,
                                colorScheme,
                              ),
                            ),
                            DataCell(Text(_formatDate(subscription.startedAt))),
                            DataCell(
                              _buildExpiryCell(
                                subscription.expiresAt,
                                colorScheme,
                              ),
                            ),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (subscription.status == 'active') ...[
                                    IconButton(
                                      icon: const Icon(
                                        Icons.autorenew,
                                        size: 20,
                                      ),
                                      tooltip: 'Renew',
                                      onPressed: () => _showRenewDialog(
                                        context,
                                        subscriptionNotifier,
                                        subscription,
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.cancel_outlined,
                                        size: 20,
                                        color: colorScheme.error,
                                      ),
                                      tooltip: 'Cancel',
                                      onPressed: () => _showCancelConfirmation(
                                        context,
                                        subscriptionNotifier,
                                        subscription,
                                      ),
                                    ),
                                  ] else ...[
                                    IconButton(
                                      icon: const Icon(Icons.refresh, size: 20),
                                      tooltip: 'Reactivate',
                                      onPressed: () => _showRenewDialog(
                                        context,
                                        subscriptionNotifier,
                                        subscription,
                                      ),
                                    ),
                                  ],
                                  IconButton(
                                    icon: Icon(
                                      Icons.delete_outline,
                                      size: 20,
                                      color: colorScheme.error,
                                    ),
                                    tooltip: 'Delete',
                                    onPressed: () => _showDeleteConfirmation(
                                      context,
                                      subscriptionNotifier,
                                      subscription,
                                    ),
                                  ),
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
        ),
      ),
    );
  }

  Widget _buildPlanChip(String planType, ColorScheme colorScheme) {
    Color bgColor;
    Color textColor;

    switch (planType.toLowerCase()) {
      case 'enterprise':
        bgColor = Colors.purple.withValues(alpha: 0.1);
        textColor = Colors.purple.shade700;
        break;
      case 'premium':
        bgColor = Colors.amber.withValues(alpha: 0.1);
        textColor = Colors.amber.shade800;
        break;
      case 'basic':
        bgColor = Colors.blue.withValues(alpha: 0.1);
        textColor = Colors.blue.shade700;
        break;
      default:
        bgColor = colorScheme.surfaceContainerHighest;
        textColor = colorScheme.onSurface;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        planType,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status, ColorScheme colorScheme) {
    Color color;
    IconData icon;

    switch (status.toLowerCase()) {
      case 'active':
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      case 'cancelled':
        color = Colors.red;
        icon = Icons.cancel;
        break;
      case 'expired':
        color = Colors.orange;
        icon = Icons.schedule;
        break;
      case 'pending':
        color = Colors.blue;
        icon = Icons.pending;
        break;
      default:
        color = Colors.grey;
        icon = Icons.help_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            status[0].toUpperCase() + status.substring(1),
            style: TextStyle(
              color: color.shade700,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpiryCell(DateTime? expiresAt, ColorScheme colorScheme) {
    if (expiresAt == null) return const Text('-');

    final now = DateTime.now();
    final daysUntilExpiry = expiresAt.difference(now).inDays;

    Color textColor = colorScheme.onSurface;
    IconData? icon;

    if (daysUntilExpiry < 0) {
      textColor = Colors.red;
      icon = Icons.error_outline;
    } else if (daysUntilExpiry <= 7) {
      textColor = Colors.orange;
      icon = Icons.warning_amber;
    } else if (daysUntilExpiry <= 30) {
      textColor = Colors.amber.shade700;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: textColor),
          const SizedBox(width: 4),
        ],
        Text(
          _formatDate(expiresAt),
          style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _showCreateSubscriptionDialog(
    BuildContext context,
    SubscriptionNotifier notifier,
    List<ProductModel> products,
    List<ClientModel> clients,
  ) async {
    String? selectedProductId;
    String? selectedClientId;
    String selectedPlan = 'basic';
    DateTime expiresAt = DateTime.now().add(const Duration(days: 365));

    final plans = ['basic', 'premium', 'enterprise'];

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.add_card),
              SizedBox(width: 12),
              Text('New Subscription'),
            ],
          ),
          content: SizedBox(
            width: 450,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedProductId,
                  decoration: const InputDecoration(
                    labelText: 'Product *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.inventory_2),
                  ),
                  hint: const Text('Select a product'),
                  items: products
                      .map(
                        (p) =>
                            DropdownMenuItem(value: p.id, child: Text(p.name)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => selectedProductId = value),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedClientId,
                  decoration: const InputDecoration(
                    labelText: 'Client *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.business),
                  ),
                  hint: const Text('Select a client'),
                  items: clients
                      .map(
                        (c) =>
                            DropdownMenuItem(value: c.id, child: Text(c.name)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => selectedClientId = value),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedPlan,
                  decoration: const InputDecoration(
                    labelText: 'Plan Type',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.card_membership),
                  ),
                  items: plans
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(p[0].toUpperCase() + p.substring(1)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => selectedPlan = value ?? 'basic'),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.event),
                  title: const Text('Expiration Date'),
                  subtitle: Text(_formatDate(expiresAt)),
                  trailing: const Icon(Icons.edit_calendar),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: expiresAt,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                    );
                    if (picked != null) {
                      setDialogState(() => expiresAt = picked);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context, true),
              icon: const Icon(Icons.check),
              label: const Text('Create'),
            ),
          ],
        ),
      ),
    );

    if (result == true && mounted) {
      if (selectedProductId == null || selectedClientId == null) {
        _showSnackBar('Product and Client are required', isError: true);
        return;
      }

      // Generate tenant ID from client slug or ID
      final client = clients.firstWhere((c) => c.id == selectedClientId);
      final tenantId = client.slug;

      final subscription = await notifier.createSubscription(
        productId: selectedProductId!,
        clientId: selectedClientId!,
        tenantId: tenantId,
        planType: selectedPlan,
        expiresAt: expiresAt,
      );

      if (subscription != null) {
        _showSnackBar('Subscription created successfully');
      } else {
        _showSnackBar('Failed to create subscription', isError: true);
      }
    }
  }

  Future<void> _showRenewDialog(
    BuildContext context,
    SubscriptionNotifier notifier,
    SubscriptionModel subscription,
  ) async {
    DateTime newExpiresAt = DateTime.now().add(const Duration(days: 365));
    String newPlan = subscription.planType;
    final plans = ['basic', 'premium', 'enterprise'];

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.autorenew),
              SizedBox(width: 12),
              Text('Renew Subscription'),
            ],
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: newPlan,
                  decoration: const InputDecoration(
                    labelText: 'Plan Type',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.card_membership),
                  ),
                  items: plans
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(p[0].toUpperCase() + p.substring(1)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setDialogState(
                    () => newPlan = value ?? subscription.planType,
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.event),
                  title: const Text('New Expiration Date'),
                  subtitle: Text(_formatDate(newExpiresAt)),
                  trailing: const Icon(Icons.edit_calendar),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: newExpiresAt,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                    );
                    if (picked != null) {
                      setDialogState(() => newExpiresAt = picked);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context, true),
              icon: const Icon(Icons.autorenew),
              label: const Text('Renew'),
            ),
          ],
        ),
      ),
    );

    if (result == true && mounted) {
      final updated = await notifier.renewSubscription(
        id: subscription.id,
        newExpiresAt: newExpiresAt,
        newPlanType: newPlan != subscription.planType ? newPlan : null,
      );

      if (updated != null) {
        _showSnackBar('Subscription renewed successfully');
      } else {
        _showSnackBar('Failed to renew subscription', isError: true);
      }
    }
  }

  Future<void> _showCancelConfirmation(
    BuildContext context,
    SubscriptionNotifier notifier,
    SubscriptionModel subscription,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.cancel,
          color: Theme.of(context).colorScheme.error,
          size: 48,
        ),
        title: const Text('Cancel Subscription'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Are you sure you want to cancel this subscription?'),
            SizedBox(height: 12),
            Text(
              'The client will lose access to this product immediately.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep Active'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            icon: const Icon(Icons.cancel),
            label: const Text('Cancel Subscription'),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      final updated = await notifier.cancelSubscription(subscription.id);

      if (updated != null) {
        _showSnackBar('Subscription cancelled');
      } else {
        _showSnackBar('Failed to cancel subscription', isError: true);
      }
    }
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    SubscriptionNotifier notifier,
    SubscriptionModel subscription,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.warning_amber_rounded,
          color: Theme.of(context).colorScheme.error,
          size: 48,
        ),
        title: const Text('Delete Subscription'),
        content: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.errorContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'This action cannot be undone. This will permanently delete the subscription record.',
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            icon: const Icon(Icons.delete),
            label: const Text('Delete'),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      final success = await notifier.deleteSubscription(subscription.id);

      if (success) {
        _showSnackBar('Subscription deleted');
      } else {
        _showSnackBar('Failed to delete subscription', isError: true);
      }
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

extension on Color {
  Color get shade700 => this;
}
