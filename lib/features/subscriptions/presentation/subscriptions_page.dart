import 'package:flutter/material.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';

/// Subscriptions page (placeholder for Phase 2)
class SubscriptionsPage extends StatelessWidget {
  const SubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  onPressed: () {},
                  icon: const Icon(Icons.add_card),
                  label: const Text('New Subscription'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Expanded(
              child: EmptyState(
                icon: Icons.subscriptions_outlined,
                title: 'Subscriptions Module',
                message:
                    'This module will be implemented in Phase 2.\nManage all subscriptions and billing here.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
