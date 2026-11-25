import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/widgets/cards.dart';
import 'package:techwareafricaadimn/core/widgets/chips.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/state/theme_provider.dart';
import 'package:techwareafricaadimn/state/user_provider.dart';

/// Settings page - Founder Control Room
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeader(
              title: 'Settings',
              subtitle: 'Founder Control Room - Configure your admin panel',
              breadcrumbs: ['Dashboard', 'Settings'],
            ),
            const SizedBox(height: 24),

            // Tab bar
            TabBar(
              controller: _tabController,
              isScrollable: true,
              tabs: const [
                Tab(text: 'Profile', icon: Icon(Icons.person_outline)),
                Tab(text: 'Appearance', icon: Icon(Icons.palette_outlined)),
                Tab(text: 'Security', icon: Icon(Icons.security_outlined)),
                Tab(text: 'System', icon: Icon(Icons.settings_outlined)),
                Tab(text: 'About', icon: Icon(Icons.info_outline)),
              ],
            ),
            const SizedBox(height: 24),

            // Tab content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  _ProfileTab(),
                  _AppearanceTab(),
                  _SecurityTab(),
                  _SystemTab(),
                  _AboutTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Profile tab
class _ProfileTab extends ConsumerWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoCard(
            title: 'Profile Information',
            icon: Icons.person_outline,
            child: Column(
              children: [
                ListTile(
                  leading: UserAvatar(name: user?.fullName, size: 72),
                  title: Text(
                    user?.fullName ?? 'Admin User',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user?.email ?? 'admin@techwareafrica.com'),
                      const SizedBox(height: 4),
                      RoleBadge(role: user?.role ?? 'admin'),
                    ],
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: () => _showEditProfileDialog(context, ref),
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Profile'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () => _showChangePasswordDialog(context),
                      icon: const Icon(Icons.lock_outline),
                      label: const Text('Change Password'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Account Details',
            icon: Icons.account_circle_outlined,
            child: Column(
              children: [
                _SettingRow(
                  label: 'User ID',
                  value: user?.id ?? '-',
                  canCopy: true,
                ),
                const Divider(),
                _SettingRow(label: 'Email', value: user?.email ?? '-'),
                const Divider(),
                _SettingRow(
                  label: 'Role',
                  value: user?.role.toUpperCase() ?? 'ADMIN',
                ),
                const Divider(),
                _SettingRow(
                  label: 'Status',
                  value: user?.isActive ?? false ? 'Active' : 'Inactive',
                  valueColor: user?.isActive ?? false
                      ? Colors.green
                      : Colors.red,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, WidgetRef ref) {
    final user = ref.read(currentUserProvider);
    final nameController = TextEditingController(text: user?.fullName);
    final emailController = TextEditingController(text: user?.email);

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Current Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'New Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm New Password',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Password changed successfully')),
              );
            },
            child: const Text('Change Password'),
          ),
        ],
      ),
    );
  }
}

/// Appearance tab
class _AppearanceTab extends ConsumerWidget {
  const _AppearanceTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoCard(
            title: 'Theme',
            icon: Icons.palette_outlined,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    themeMode == ThemeMode.dark
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                  title: const Text('Theme Mode'),
                  subtitle: Text(
                    themeMode == ThemeMode.dark ? 'Dark mode' : 'Light mode',
                  ),
                  trailing: Switch(
                    value: themeMode == ThemeMode.dark,
                    onChanged: (_) {
                      ref.read(themeModeProvider.notifier).toggleTheme();
                    },
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Brand Colors',
            icon: Icons.color_lens_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ColorSwatch(
                  label: 'Primary Color',
                  color: AppColors.primary,
                  hexCode: '#232F3E',
                ),
                const SizedBox(height: 16),
                _ColorSwatch(
                  label: 'Accent Color',
                  color: AppColors.accent,
                  hexCode: '#FF9900',
                ),
                const SizedBox(height: 16),
                Text(
                  'Brand colors are configured in the theme settings.',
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
          const SizedBox(height: 24),

          InfoCard(
            title: 'Display Settings',
            icon: Icons.display_settings_outlined,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.density_small),
                  title: const Text('Compact Mode'),
                  subtitle: const Text(
                    'Use smaller spacing throughout the app',
                  ),
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Coming soon')),
                      );
                    },
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.animation),
                  title: const Text('Animations'),
                  subtitle: const Text('Enable smooth transitions'),
                  trailing: Switch(value: true, onChanged: (value) {}),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Security tab
class _SecurityTab extends ConsumerWidget {
  const _SecurityTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoCard(
            title: 'Two-Factor Authentication',
            icon: Icons.security,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.phonelink_lock),
                  title: const Text('2FA Status'),
                  subtitle: const Text(
                    'Add an extra layer of security to your account',
                  ),
                  trailing: const StatusChip(
                    label: 'Not Enabled',
                    status: StatusType.inactive,
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('2FA setup coming soon')),
                    );
                  },
                  icon: const Icon(Icons.security),
                  label: const Text('Enable 2FA'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Active Sessions',
            icon: Icons.devices,
            child: Column(
              children: [
                _SessionRow(
                  device: 'Chrome on Linux',
                  location: 'Nairobi, Kenya',
                  lastActive: 'Current session',
                  isCurrent: true,
                ),
                const Divider(),
                _SessionRow(
                  device: 'Safari on macOS',
                  location: 'Nairobi, Kenya',
                  lastActive: '2 hours ago',
                  isCurrent: false,
                ),
                const Divider(),
                _SessionRow(
                  device: 'Firefox on Windows',
                  location: 'Mombasa, Kenya',
                  lastActive: 'Yesterday',
                  isCurrent: false,
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Other sessions logged out'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Log Out Other Sessions'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Login History',
            icon: Icons.history,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: const Text('Successful login'),
                  subtitle: const Text('Chrome on Linux • Nairobi, Kenya'),
                  trailing: const Text('Just now'),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: const Text('Successful login'),
                  subtitle: const Text('Safari on macOS • Nairobi, Kenya'),
                  trailing: const Text('Yesterday'),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.error, color: Colors.red),
                  title: const Text('Failed login attempt'),
                  subtitle: const Text('Unknown device • Lagos, Nigeria'),
                  trailing: const Text('3 days ago'),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: () => context.go('/audit-logs'),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('View Full Audit Logs'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// System tab
class _SystemTab extends ConsumerWidget {
  const _SystemTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoCard(
            title: 'Admin Management',
            icon: Icons.admin_panel_settings,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Manage administrators and their permissions.',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: () => context.go('/users'),
                      icon: const Icon(Icons.people),
                      label: const Text('Manage Users'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () => _showInviteAdminDialog(context),
                      icon: const Icon(Icons.person_add),
                      label: const Text('Invite Admin'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'API Keys',
            icon: Icons.key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Manage API keys for integrations and external services.',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 16),
                _ApiKeyRow(
                  name: 'Production API Key',
                  lastUsed: 'Last used 2 hours ago',
                  isActive: true,
                ),
                const Divider(),
                _ApiKeyRow(
                  name: 'Development API Key',
                  lastUsed: 'Last used 5 days ago',
                  isActive: true,
                ),
                const Divider(),
                _ApiKeyRow(
                  name: 'Legacy API Key',
                  lastUsed: 'Never used',
                  isActive: false,
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('New API key generated')),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Generate New Key'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Backup & Restore',
            icon: Icons.backup,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: const Icon(Icons.cloud_done, color: Colors.green),
                  title: const Text('Last Backup'),
                  subtitle: const Text('January 5, 2026 at 3:00 AM'),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Backup started...')),
                        );
                      },
                      icon: const Icon(Icons.backup),
                      label: const Text('Create Backup'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Select a backup file to restore'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.restore),
                      label: const Text('Restore Backup'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Quick Links',
            icon: Icons.link,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.analytics),
                  title: const Text('Analytics'),
                  subtitle: const Text('View detailed reports'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/analytics'),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('Audit Logs'),
                  subtitle: const Text('Track all admin activities'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/audit-logs'),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('Notifications'),
                  subtitle: const Text('Manage notification preferences'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/notifications'),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showInviteAdminDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Invite Admin'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(),
                  hintText: 'admin@example.com',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Role',
                  border: OutlineInputBorder(),
                ),
                value: 'admin',
                items: const [
                  DropdownMenuItem(
                    value: 'super_admin',
                    child: Text('Super Admin'),
                  ),
                  DropdownMenuItem(value: 'admin', child: Text('Admin')),
                  DropdownMenuItem(value: 'support', child: Text('Support')),
                  DropdownMenuItem(value: 'billing', child: Text('Billing')),
                ],
                onChanged: (value) {},
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Invitation sent!')));
            },
            child: const Text('Send Invitation'),
          ),
        ],
      ),
    );
  }
}

/// About tab
class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoCard(
            title: 'Application Info',
            icon: Icons.info_outline,
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.dashboard_customize,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  title: const Text(
                    'TechWareAfrica Admin Panel',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('Multi-SaaS Admin Dashboard'),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 24),
                _SettingRow(label: 'Version', value: '1.0.0'),
                const Divider(),
                _SettingRow(label: 'Build', value: '2026.01.05'),
                const Divider(),
                _SettingRow(label: 'Flutter', value: '3.22+'),
                const Divider(),
                _SettingRow(label: 'Environment', value: 'Production'),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'System Status',
            icon: Icons.health_and_safety,
            child: Column(
              children: [
                _StatusRow(
                  label: 'API Server',
                  status: 'Operational',
                  isHealthy: true,
                ),
                const Divider(),
                _StatusRow(
                  label: 'Database',
                  status: 'Operational',
                  isHealthy: true,
                ),
                const Divider(),
                _StatusRow(
                  label: 'Authentication',
                  status: 'Operational',
                  isHealthy: true,
                ),
                const Divider(),
                _StatusRow(
                  label: 'Storage',
                  status: 'Operational',
                  isHealthy: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          InfoCard(
            title: 'Support & Documentation',
            icon: Icons.help_outline,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.book),
                  title: const Text('Documentation'),
                  subtitle: const Text('Read the admin guide'),
                  trailing: const Icon(Icons.open_in_new),
                  onTap: () {},
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: const Text('Contact Support'),
                  subtitle: const Text('support@techwareafrica.com'),
                  trailing: const Icon(Icons.open_in_new),
                  onTap: () {},
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.bug_report),
                  title: const Text('Report a Bug'),
                  subtitle: const Text('Help us improve'),
                  trailing: const Icon(Icons.open_in_new),
                  onTap: () {},
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Center(
            child: Text(
              '© 2026 Lwena TechWareAfrica. All rights reserved.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Setting row widget
class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.label,
    required this.value,
    this.canCopy = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool canCopy;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w500, color: valueColor),
          ),
          if (canCopy) ...[
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.copy, size: 18),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: value));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copied to clipboard')),
                );
              },
              tooltip: 'Copy',
              iconSize: 18,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ],
      ),
    );
  }
}

/// Color swatch widget
class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.label,
    required this.color,
    required this.hexCode,
  });

  final String label;
  final Color color;
  final String hexCode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            Text(
              hexCode,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Session row widget
class _SessionRow extends StatelessWidget {
  const _SessionRow({
    required this.device,
    required this.location,
    required this.lastActive,
    required this.isCurrent,
  });

  final String device;
  final String location;
  final String lastActive;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.devices, color: isCurrent ? Colors.green : null),
      title: Row(
        children: [
          Text(device),
          if (isCurrent) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Current',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
      subtitle: Text('$location • $lastActive'),
      trailing: isCurrent
          ? null
          : IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {},
              tooltip: 'Revoke session',
            ),
      contentPadding: EdgeInsets.zero,
    );
  }
}

/// API key row widget
class _ApiKeyRow extends StatelessWidget {
  const _ApiKeyRow({
    required this.name,
    required this.lastUsed,
    required this.isActive,
  });

  final String name;
  final String lastUsed;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        Icons.vpn_key,
        color: isActive ? Colors.green : Colors.grey,
      ),
      title: Text(name),
      subtitle: Text(lastUsed),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            IconButton(
              icon: const Icon(Icons.copy),
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('API key copied')));
              },
              tooltip: 'Copy key',
            ),
          IconButton(
            icon: Icon(
              isActive ? Icons.delete_outline : Icons.restore,
              color: isActive ? Colors.red : Colors.blue,
            ),
            onPressed: () {},
            tooltip: isActive ? 'Revoke' : 'Restore',
          ),
        ],
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}

/// Status row widget
class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.label,
    required this.status,
    required this.isHealthy,
  });

  final String label;
  final String status;
  final bool isHealthy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: isHealthy ? Colors.green : Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(label),
          const Spacer(),
          Text(
            status,
            style: TextStyle(
              color: isHealthy ? Colors.green : Colors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
