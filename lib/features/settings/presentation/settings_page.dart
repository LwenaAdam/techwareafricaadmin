import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/widgets/cards.dart';
import 'package:techwareafricaadimn/core/widgets/chips.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/state/theme_provider.dart';
import 'package:techwareafricaadimn/state/user_provider.dart';

/// Settings page
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeader(
              title: 'Settings',
              subtitle: 'Configure your admin panel preferences',
              breadcrumbs: ['Dashboard', 'Settings'],
            ),
            const SizedBox(height: 24),

            // Profile section
            InfoCard(
              title: 'Profile',
              icon: Icons.person_outline,
              child: Column(
                children: [
                  ListTile(
                    leading: UserAvatar(name: user?.fullName, size: 56),
                    title: Text(user?.fullName ?? 'Admin User'),
                    subtitle: Text(user?.email ?? 'admin@TechWareAfrica.com'),
                    trailing: RoleBadge(role: user?.role ?? 'admin'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit Profile'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.lock_outline),
                        label: const Text('Change Password'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Appearance section
            InfoCard(
              title: 'Appearance',
              icon: Icons.palette_outlined,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.dark_mode_outlined),
                    title: const Text('Theme'),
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

            // Security section
            InfoCard(
              title: 'Security',
              icon: Icons.security_outlined,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.security),
                    title: const Text('Two-Factor Authentication'),
                    subtitle: const Text('Add an extra layer of security'),
                    trailing: const StatusChip(
                      label: 'Not Enabled',
                      status: StatusType.inactive,
                    ),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.devices),
                    title: const Text('Active Sessions'),
                    subtitle: const Text('Manage your active sessions'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.history),
                    title: const Text('Login History'),
                    subtitle: const Text('View your recent login activity'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // System section
            InfoCard(
              title: 'System',
              icon: Icons.settings_outlined,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.admin_panel_settings),
                    title: const Text('Admin Management'),
                    subtitle: const Text('Manage other administrators'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.backup),
                    title: const Text('Backup & Restore'),
                    subtitle: const Text('Manage data backups'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.article_outlined),
                    title: const Text('Audit Logs'),
                    subtitle: const Text('View all admin activities'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // About section
            InfoCard(
              title: 'About',
              icon: Icons.info_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    title: const Text('TechWareAfrica Admin Panel'),
                    subtitle: const Text('Version 1.0.0'),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.dashboard_customize,
                        color: AppColors.white,
                      ),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '© 2026 Lwena TechWareAfrica. All rights reserved.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
