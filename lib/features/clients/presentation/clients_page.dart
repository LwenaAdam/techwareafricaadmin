import 'package:flutter/material.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';

/// Clients page (placeholder for Phase 2)
class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Client'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Expanded(
              child: EmptyState(
                icon: Icons.business_outlined,
                title: 'Clients Module',
                message:
                    'This module will be implemented in Phase 2.\nManage all your business clients here.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
