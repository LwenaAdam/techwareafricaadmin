import 'package:flutter/material.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';

/// Products page (placeholder for Phase 2)
class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'Products',
              subtitle: 'Manage your SaaS products and services',
              breadcrumbs: const ['Dashboard', 'Products'],
              actions: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Product'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Expanded(
              child: EmptyState(
                icon: Icons.inventory_2_outlined,
                title: 'Products Module',
                message:
                    'This module will be implemented in Phase 2.\nManage all your SaaS products here.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
