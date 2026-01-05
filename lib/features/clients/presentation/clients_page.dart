import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/state/state.dart';

/// Clients management page with full CRUD operations
class ClientsPage extends ConsumerStatefulWidget {
  const ClientsPage({super.key});

  @override
  ConsumerState<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends ConsumerState<ClientsPage> {
  String _searchQuery = '';
  bool _showActiveOnly = false;

  List<ClientModel> _filterClients(List<ClientModel> clients) {
    var filtered = clients;

    if (_showActiveOnly) {
      filtered = filtered.where((c) => c.isActive).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (c) =>
                c.name.toLowerCase().contains(query) ||
                c.slug.toLowerCase().contains(query) ||
                (c.email?.toLowerCase().contains(query) ?? false) ||
                (c.country?.toLowerCase().contains(query) ?? false),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final clientsAsync = ref.watch(clientsProvider);
    final clientNotifier = ref.read(clientNotifierProvider.notifier);
    final notifierState = ref.watch(clientNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'Clients',
              subtitle: 'Manage your business clients and their access',
              breadcrumbs: const ['Dashboard', 'Clients'],
              actions: [
                ElevatedButton.icon(
                  onPressed: () =>
                      _showCreateClientDialog(context, clientNotifier),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Client'),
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
                      hintText: 'Search clients...',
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
                FilterChip(
                  label: const Text('Active Only'),
                  selected: _showActiveOnly,
                  onSelected: (value) =>
                      setState(() => _showActiveOnly = value),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () => ref.invalidate(clientsProvider),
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
              child: clientsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => ErrorState(
                  message: error.toString(),
                  onRetry: () => ref.invalidate(clientsProvider),
                ),
                data: (clients) {
                  final filteredClients = _filterClients(clients);

                  if (filteredClients.isEmpty) {
                    return EmptyState(
                      icon: Icons.business_outlined,
                      title: clients.isEmpty
                          ? 'No Clients Yet'
                          : 'No Matching Clients',
                      message: clients.isEmpty
                          ? 'Add your first client to get started.'
                          : 'Try adjusting your search or filters.',
                      actionLabel: clients.isEmpty ? 'Add Client' : null,
                      onAction: clients.isEmpty
                          ? () =>
                                _showCreateClientDialog(context, clientNotifier)
                          : null,
                    );
                  }

                  return Card(
                    child: DataTable2(
                      columnSpacing: 12,
                      horizontalMargin: 16,
                      minWidth: 1000,
                      headingRowColor: WidgetStateProperty.all(
                        colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.5,
                        ),
                      ),
                      columns: const [
                        DataColumn2(label: Text('Client'), size: ColumnSize.L),
                        DataColumn2(label: Text('Slug'), size: ColumnSize.S),
                        DataColumn2(label: Text('Email'), size: ColumnSize.M),
                        DataColumn2(label: Text('Phone'), size: ColumnSize.M),
                        DataColumn2(label: Text('Country'), size: ColumnSize.S),
                        DataColumn2(label: Text('Status'), size: ColumnSize.S),
                        DataColumn2(
                          label: Text('Actions'),
                          size: ColumnSize.S,
                          fixedWidth: 140,
                        ),
                      ],
                      rows: filteredClients
                          .map(
                            (client) => DataRow2(
                              cells: [
                                DataCell(
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 18,
                                        backgroundColor:
                                            colorScheme.primaryContainer,
                                        child: Text(
                                          _getInitials(client.name),
                                          style: TextStyle(
                                            color:
                                                colorScheme.onPrimaryContainer,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              client.name,
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            if (client.address != null)
                                              Text(
                                                client.address!,
                                                style: theme.textTheme.bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme.outline,
                                                    ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: colorScheme.secondaryContainer,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      client.slug,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: colorScheme
                                                .onSecondaryContainer,
                                            fontFamily: 'monospace',
                                          ),
                                    ),
                                  ),
                                ),
                                DataCell(Text(client.email ?? '-')),
                                DataCell(Text(client.phone ?? '-')),
                                DataCell(
                                  client.country != null
                                      ? Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.location_on_outlined,
                                              size: 16,
                                              color: colorScheme.outline,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(client.country!),
                                          ],
                                        )
                                      : const Text('-'),
                                ),
                                DataCell(
                                  _buildStatusChip(
                                    client.isActive,
                                    colorScheme,
                                  ),
                                ),
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                          size: 20,
                                        ),
                                        tooltip: 'Edit',
                                        onPressed: () => _showEditClientDialog(
                                          context,
                                          clientNotifier,
                                          client,
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          client.isActive
                                              ? Icons.toggle_on
                                              : Icons.toggle_off,
                                          size: 24,
                                          color: client.isActive
                                              ? colorScheme.primary
                                              : colorScheme.outline,
                                        ),
                                        tooltip: client.isActive
                                            ? 'Deactivate'
                                            : 'Activate',
                                        onPressed: () => _toggleClientStatus(
                                          clientNotifier,
                                          client,
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete_outline,
                                          size: 20,
                                          color: colorScheme.error,
                                        ),
                                        tooltip: 'Delete',
                                        onPressed: () =>
                                            _showDeleteConfirmation(
                                              context,
                                              clientNotifier,
                                              client,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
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

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  Widget _buildStatusChip(bool isActive, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive
            ? Colors.green.withValues(alpha: 0.1)
            : Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? Colors.green : Colors.grey,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive ? Colors.green : Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            isActive ? 'Active' : 'Inactive',
            style: TextStyle(
              color: isActive ? Colors.green.shade700 : Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showCreateClientDialog(
    BuildContext context,
    ClientNotifier notifier,
  ) async {
    final nameController = TextEditingController();
    final slugController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final countryController = TextEditingController();
    bool isActive = true;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.business_outlined),
              SizedBox(width: 12),
              Text('Add Client'),
            ],
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: nameController,
                          decoration: const InputDecoration(
                            labelText: 'Client Name *',
                            hintText: 'e.g., Acme Corporation',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.business),
                          ),
                          textCapitalization: TextCapitalization.words,
                          onChanged: (value) {
                            // Auto-generate slug from name
                            slugController.text = value
                                .toLowerCase()
                                .replaceAll(RegExp(r'[^a-z0-9]'), '_')
                                .replaceAll(RegExp(r'_+'), '_');
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: slugController,
                          decoration: const InputDecoration(
                            labelText: 'Slug *',
                            hintText: 'e.g., acme_corp',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.link),
                            helperText: 'Unique identifier',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            hintText: 'contact@example.com',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: phoneController,
                          decoration: const InputDecoration(
                            labelText: 'Phone',
                            hintText: '+254 700 000 000',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.phone),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      hintText: 'Street address, City',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: countryController,
                    decoration: const InputDecoration(
                      labelText: 'Country',
                      hintText: 'e.g., Kenya',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.flag),
                    ),
                    textCapitalization: TextCapitalization.words,
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Active'),
                    subtitle: const Text(
                      'Client can access subscribed products',
                    ),
                    value: isActive,
                    onChanged: (value) =>
                        setDialogState(() => isActive = value),
                  ),
                ],
              ),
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
      if (nameController.text.isEmpty || slugController.text.isEmpty) {
        _showSnackBar('Name and Slug are required', isError: true);
        return;
      }

      final client = await notifier.createClient(
        name: nameController.text,
        slug: slugController.text.toLowerCase().replaceAll(' ', '_'),
        email: emailController.text.isEmpty ? null : emailController.text,
        phone: phoneController.text.isEmpty ? null : phoneController.text,
        address: addressController.text.isEmpty ? null : addressController.text,
        country: countryController.text.isEmpty ? null : countryController.text,
        isActive: isActive,
      );

      if (client != null) {
        _showSnackBar('Client "${client.name}" created successfully');
      } else {
        _showSnackBar('Failed to create client', isError: true);
      }
    }

    nameController.dispose();
    slugController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    countryController.dispose();
  }

  Future<void> _showEditClientDialog(
    BuildContext context,
    ClientNotifier notifier,
    ClientModel client,
  ) async {
    final nameController = TextEditingController(text: client.name);
    final emailController = TextEditingController(text: client.email);
    final phoneController = TextEditingController(text: client.phone);
    final addressController = TextEditingController(text: client.address);
    final countryController = TextEditingController(text: client.country);
    bool isActive = client.isActive;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.edit),
              SizedBox(width: 12),
              Text('Edit Client'),
            ],
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: nameController,
                          decoration: const InputDecoration(
                            labelText: 'Client Name',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.business),
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          enabled: false,
                          decoration: InputDecoration(
                            labelText: 'Slug',
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.link),
                            hintText: client.slug,
                            helperText: 'Cannot be changed',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: phoneController,
                          decoration: const InputDecoration(
                            labelText: 'Phone',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.phone),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: countryController,
                    decoration: const InputDecoration(
                      labelText: 'Country',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.flag),
                    ),
                    textCapitalization: TextCapitalization.words,
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Active'),
                    subtitle: const Text(
                      'Client can access subscribed products',
                    ),
                    value: isActive,
                    onChanged: (value) =>
                        setDialogState(() => isActive = value),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context, true),
              icon: const Icon(Icons.save),
              label: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (result == true && mounted) {
      final updated = await notifier.updateClient(
        id: client.id,
        name: nameController.text != client.name ? nameController.text : null,
        email: emailController.text != client.email
            ? emailController.text
            : null,
        phone: phoneController.text != client.phone
            ? phoneController.text
            : null,
        address: addressController.text != client.address
            ? addressController.text
            : null,
        country: countryController.text != client.country
            ? countryController.text
            : null,
        isActive: isActive != client.isActive ? isActive : null,
      );

      if (updated != null) {
        _showSnackBar('Client "${updated.name}" updated successfully');
      } else {
        _showSnackBar('Failed to update client', isError: true);
      }
    }

    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    countryController.dispose();
  }

  Future<void> _toggleClientStatus(
    ClientNotifier notifier,
    ClientModel client,
  ) async {
    final updated = await notifier.toggleClientStatus(
      client.id,
      !client.isActive,
    );

    if (updated != null) {
      _showSnackBar(
        'Client "${updated.name}" ${updated.isActive ? 'activated' : 'deactivated'}',
      );
    } else {
      _showSnackBar('Failed to update client status', isError: true);
    }
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    ClientNotifier notifier,
    ClientModel client,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.warning_amber_rounded,
          color: Theme.of(context).colorScheme.error,
          size: 48,
        ),
        title: const Text('Delete Client'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Are you sure you want to delete "${client.name}"?'),
            const SizedBox(height: 12),
            Container(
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
                      'This action cannot be undone. All associated subscriptions and data will be affected.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
      final success = await notifier.deleteClient(client.id);

      if (success) {
        _showSnackBar('Client "${client.name}" deleted');
      } else {
        _showSnackBar('Failed to delete client', isError: true);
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
