import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/state/state.dart';

/// Users management page with full CRUD operations
class UsersPage extends ConsumerStatefulWidget {
  const UsersPage({super.key});

  @override
  ConsumerState<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends ConsumerState<UsersPage> {
  String _searchQuery = '';
  String _roleFilter = 'all';

  static const _roles = ['all', 'super_admin', 'admin', 'manager', 'user'];

  List<UserModel> _filterUsers(List<UserModel> users) {
    var filtered = users;

    if (_roleFilter != 'all') {
      filtered = filtered.where((u) => u.role == _roleFilter).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (u) =>
                u.email.toLowerCase().contains(query) ||
                (u.firstName?.toLowerCase().contains(query) ?? false) ||
                (u.lastName?.toLowerCase().contains(query) ?? false) ||
                u.role.toLowerCase().contains(query),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final usersAsync = ref.watch(allUsersProvider);
    final clientsAsync = ref.watch(clientsProvider);
    final productsAsync = ref.watch(productsProvider);
    final userNotifier = ref.read(userManagementNotifierProvider.notifier);
    final notifierState = ref.watch(userManagementNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'Users & Employees',
              subtitle: 'Manage users, roles, and permissions',
              breadcrumbs: const ['Dashboard', 'Users'],
              actions: [
                ElevatedButton.icon(
                  onPressed: () => _showCreateUserDialog(
                    context,
                    userNotifier,
                    clientsAsync.valueOrNull ?? [],
                    productsAsync.valueOrNull ?? [],
                  ),
                  icon: const Icon(Icons.person_add),
                  label: const Text('Add User'),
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
                      hintText: 'Search users...',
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
                  label: const Text('Role'),
                  onSelected: (value) =>
                      setState(() => _roleFilter = value ?? 'all'),
                  dropdownMenuEntries: _roles
                      .map(
                        (r) => DropdownMenuEntry(
                          value: r,
                          label: _formatRoleName(r),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () => ref.invalidate(allUsersProvider),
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
              child: usersAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => ErrorState(
                  message: error.toString(),
                  onRetry: () => ref.invalidate(allUsersProvider),
                ),
                data: (users) {
                  final clients = clientsAsync.valueOrNull ?? [];
                  final products = productsAsync.valueOrNull ?? [];
                  final filteredUsers = _filterUsers(users);

                  if (filteredUsers.isEmpty) {
                    return EmptyState(
                      icon: Icons.people_outlined,
                      title: users.isEmpty
                          ? 'No Users Yet'
                          : 'No Matching Users',
                      message: users.isEmpty
                          ? 'Add your first user to get started.'
                          : 'Try adjusting your search or filters.',
                      actionLabel: users.isEmpty ? 'Add User' : null,
                      onAction: users.isEmpty
                          ? () => _showCreateUserDialog(
                              context,
                              userNotifier,
                              clients,
                              products,
                            )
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
                        DataColumn2(label: Text('User'), size: ColumnSize.L),
                        DataColumn2(label: Text('Email'), size: ColumnSize.L),
                        DataColumn2(label: Text('Role'), size: ColumnSize.S),
                        DataColumn2(label: Text('Status'), size: ColumnSize.S),
                        DataColumn2(
                          label: Text('Last Login'),
                          size: ColumnSize.M,
                        ),
                        DataColumn2(
                          label: Text('Actions'),
                          size: ColumnSize.S,
                          fixedWidth: 140,
                        ),
                      ],
                      rows: filteredUsers
                          .map(
                            (user) => DataRow2(
                              cells: [
                                DataCell(
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 18,
                                        backgroundColor: _getRoleColor(
                                          user.role,
                                        ).withValues(alpha: 0.2),
                                        backgroundImage: user.avatarUrl != null
                                            ? NetworkImage(user.avatarUrl!)
                                            : null,
                                        child: user.avatarUrl == null
                                            ? Text(
                                                _getInitials(user.fullName),
                                                style: TextStyle(
                                                  color: _getRoleColor(
                                                    user.role,
                                                  ),
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12,
                                                ),
                                              )
                                            : null,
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
                                              user.fullName,
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            if (user.phone != null)
                                              Text(
                                                user.phone!,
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
                                  Text(
                                    user.email,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                DataCell(
                                  _buildRoleChip(user.role, colorScheme),
                                ),
                                DataCell(
                                  _buildStatusChip(user.isActive, colorScheme),
                                ),
                                DataCell(
                                  Text(_formatDateTime(user.lastLoginAt)),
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
                                        onPressed: () => _showEditUserDialog(
                                          context,
                                          userNotifier,
                                          user,
                                          clients,
                                          products,
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          user.isActive
                                              ? Icons.toggle_on
                                              : Icons.toggle_off,
                                          size: 24,
                                          color: user.isActive
                                              ? colorScheme.primary
                                              : colorScheme.outline,
                                        ),
                                        tooltip: user.isActive
                                            ? 'Deactivate'
                                            : 'Activate',
                                        onPressed: () => _toggleUserStatus(
                                          userNotifier,
                                          user,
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
                                              userNotifier,
                                              user,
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

  String _formatRoleName(String role) {
    if (role == 'all') return 'All Roles';
    return role
        .split('_')
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'super_admin':
        return Colors.purple;
      case 'admin':
        return Colors.indigo;
      case 'manager':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }

  Widget _buildRoleChip(String role, ColorScheme colorScheme) {
    final color = _getRoleColor(role);
    IconData icon;

    switch (role) {
      case 'super_admin':
        icon = Icons.shield;
        break;
      case 'admin':
        icon = Icons.admin_panel_settings;
        break;
      case 'manager':
        icon = Icons.manage_accounts;
        break;
      default:
        icon = Icons.person;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            _formatRoleName(role),
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(bool isActive, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return 'Never';
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    }
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  Future<void> _showCreateUserDialog(
    BuildContext context,
    UserManagementNotifier notifier,
    List<ClientModel> clients,
    List<ProductModel> products,
  ) async {
    final emailController = TextEditingController();
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final phoneController = TextEditingController();
    String selectedRole = 'user';
    String? selectedClientId;
    List<String> selectedProducts = [];
    bool isActive = true;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.person_add),
              SizedBox(width: 12),
              Text('Add User'),
            ],
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email *',
                      hintText: 'user@example.com',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: firstNameController,
                          decoration: const InputDecoration(
                            labelText: 'First Name',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.person),
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: lastNameController,
                          decoration: const InputDecoration(
                            labelText: 'Last Name',
                            border: OutlineInputBorder(),
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone',
                      hintText: '+254 700 000 000',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedRole,
                    decoration: const InputDecoration(
                      labelText: 'Role *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.badge),
                    ),
                    items: _roles
                        .where((r) => r != 'all')
                        .map(
                          (r) => DropdownMenuItem(
                            value: r,
                            child: Text(_formatRoleName(r)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setDialogState(() => selectedRole = value ?? 'user'),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedClientId,
                    decoration: const InputDecoration(
                      labelText: 'Client (optional)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.business),
                    ),
                    hint: const Text('Select a client'),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('None')),
                      ...clients.map(
                        (c) =>
                            DropdownMenuItem(value: c.id, child: Text(c.name)),
                      ),
                    ],
                    onChanged: (value) =>
                        setDialogState(() => selectedClientId = value),
                  ),
                  const SizedBox(height: 16),
                  InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Allowed Products',
                      border: OutlineInputBorder(),
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: products
                          .map(
                            (p) => FilterChip(
                              label: Text(p.name),
                              selected: selectedProducts.contains(p.id),
                              onSelected: (selected) {
                                setDialogState(() {
                                  if (selected) {
                                    selectedProducts.add(p.id);
                                  } else {
                                    selectedProducts.remove(p.id);
                                  }
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Active'),
                    subtitle: const Text('User can access the system'),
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
      if (emailController.text.isEmpty) {
        _showSnackBar('Email is required', isError: true);
        return;
      }

      final user = await notifier.createUser(
        email: emailController.text,
        role: selectedRole,
        firstName: firstNameController.text.isEmpty
            ? null
            : firstNameController.text,
        lastName: lastNameController.text.isEmpty
            ? null
            : lastNameController.text,
        phone: phoneController.text.isEmpty ? null : phoneController.text,
        clientId: selectedClientId,
        allowedProducts: selectedProducts,
        isActive: isActive,
      );

      if (user != null) {
        _showSnackBar('User "${user.email}" created successfully');
      } else {
        _showSnackBar('Failed to create user', isError: true);
      }
    }

    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
  }

  Future<void> _showEditUserDialog(
    BuildContext context,
    UserManagementNotifier notifier,
    UserModel user,
    List<ClientModel> clients,
    List<ProductModel> products,
  ) async {
    final emailController = TextEditingController(text: user.email);
    final firstNameController = TextEditingController(text: user.firstName);
    final lastNameController = TextEditingController(text: user.lastName);
    final phoneController = TextEditingController(text: user.phone);
    String selectedRole = user.role;
    String? selectedClientId = user.clientId;
    List<String> selectedProducts = List.from(user.allowedProducts);
    bool isActive = user.isActive;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.edit),
              SizedBox(width: 12),
              Text('Edit User'),
            ],
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: firstNameController,
                          decoration: const InputDecoration(
                            labelText: 'First Name',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.person),
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: lastNameController,
                          decoration: const InputDecoration(
                            labelText: 'Last Name',
                            border: OutlineInputBorder(),
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedRole,
                    decoration: const InputDecoration(
                      labelText: 'Role',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.badge),
                    ),
                    items: _roles
                        .where((r) => r != 'all')
                        .map(
                          (r) => DropdownMenuItem(
                            value: r,
                            child: Text(_formatRoleName(r)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setDialogState(() => selectedRole = value ?? user.role),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedClientId,
                    decoration: const InputDecoration(
                      labelText: 'Client (optional)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.business),
                    ),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('None')),
                      ...clients.map(
                        (c) =>
                            DropdownMenuItem(value: c.id, child: Text(c.name)),
                      ),
                    ],
                    onChanged: (value) =>
                        setDialogState(() => selectedClientId = value),
                  ),
                  const SizedBox(height: 16),
                  InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Allowed Products',
                      border: OutlineInputBorder(),
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: products
                          .map(
                            (p) => FilterChip(
                              label: Text(p.name),
                              selected: selectedProducts.contains(p.id),
                              onSelected: (selected) {
                                setDialogState(() {
                                  if (selected) {
                                    selectedProducts.add(p.id);
                                  } else {
                                    selectedProducts.remove(p.id);
                                  }
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Active'),
                    subtitle: const Text('User can access the system'),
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
      final updated = await notifier.updateUser(
        id: user.id,
        email: emailController.text != user.email ? emailController.text : null,
        role: selectedRole != user.role ? selectedRole : null,
        firstName: firstNameController.text != user.firstName
            ? firstNameController.text
            : null,
        lastName: lastNameController.text != user.lastName
            ? lastNameController.text
            : null,
        phone: phoneController.text != user.phone ? phoneController.text : null,
        clientId: selectedClientId,
        allowedProducts: selectedProducts,
        isActive: isActive != user.isActive ? isActive : null,
      );

      if (updated != null) {
        _showSnackBar('User "${updated.email}" updated successfully');
      } else {
        _showSnackBar('Failed to update user', isError: true);
      }
    }

    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
  }

  Future<void> _toggleUserStatus(
    UserManagementNotifier notifier,
    UserModel user,
  ) async {
    final updated = await notifier.toggleUserStatus(user.id, !user.isActive);

    if (updated != null) {
      _showSnackBar(
        'User "${updated.email}" ${updated.isActive ? 'activated' : 'deactivated'}',
      );
    } else {
      _showSnackBar('Failed to update user status', isError: true);
    }
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    UserManagementNotifier notifier,
    UserModel user,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.warning_amber_rounded,
          color: Theme.of(context).colorScheme.error,
          size: 48,
        ),
        title: const Text('Delete User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Are you sure you want to delete "${user.fullName}"?'),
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
                      'This action cannot be undone. The user will lose all access to the system.',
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
      final success = await notifier.deleteUser(user.id);

      if (success) {
        _showSnackBar('User deleted');
      } else {
        _showSnackBar('Failed to delete user', isError: true);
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
