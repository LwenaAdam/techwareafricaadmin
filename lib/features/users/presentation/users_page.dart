import 'package:flutter/material.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';

/// Users page (placeholder for Phase 2)
class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  onPressed: () {},
                  icon: const Icon(Icons.person_add),
                  label: const Text('Add User'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Expanded(
              child: EmptyState(
                icon: Icons.people_outlined,
                title: 'Users Module',
                message:
                    'This module will be implemented in Phase 2.\nManage all your users and their permissions here.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
