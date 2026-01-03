import 'package:flutter/material.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';

/// Analytics page (placeholder for Phase 3)
class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'Analytics',
              subtitle: 'View detailed reports and insights',
              breadcrumbs: const ['Dashboard', 'Analytics'],
              actions: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Export Report'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Expanded(
              child: EmptyState(
                icon: Icons.analytics_outlined,
                title: 'Analytics Module',
                message:
                    'This module will be implemented in Phase 3.\nView detailed analytics and export reports here.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
