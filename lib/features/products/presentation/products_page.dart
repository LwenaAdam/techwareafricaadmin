import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/data/models/models.dart';
import 'package:techwareafricaadimn/state/state.dart';

/// Products management page with full CRUD operations
class ProductsPage extends ConsumerStatefulWidget {
  const ProductsPage({super.key});

  @override
  ConsumerState<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends ConsumerState<ProductsPage> {
  String _searchQuery = '';
  bool _showActiveOnly = false;

  List<ProductModel> _filterProducts(List<ProductModel> products) {
    var filtered = products;

    if (_showActiveOnly) {
      filtered = filtered.where((p) => p.isActive).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (p) =>
                p.name.toLowerCase().contains(query) ||
                p.schemaName.toLowerCase().contains(query) ||
                (p.description?.toLowerCase().contains(query) ?? false),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productsProvider);
    final productNotifier = ref.read(productNotifierProvider.notifier);
    final notifierState = ref.watch(productNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
                  onPressed: () =>
                      _showCreateProductDialog(context, productNotifier),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Product'),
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
                      hintText: 'Search products...',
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
                  onPressed: () => ref.invalidate(productsProvider),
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
              child: productsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => ErrorState(
                  message: error.toString(),
                  onRetry: () => ref.invalidate(productsProvider),
                ),
                data: (products) {
                  final filteredProducts = _filterProducts(products);

                  if (filteredProducts.isEmpty) {
                    return EmptyState(
                      icon: Icons.inventory_2_outlined,
                      title: products.isEmpty
                          ? 'No Products Yet'
                          : 'No Matching Products',
                      message: products.isEmpty
                          ? 'Create your first product to get started.'
                          : 'Try adjusting your search or filters.',
                      actionLabel: products.isEmpty ? 'Create Product' : null,
                      onAction: products.isEmpty
                          ? () => _showCreateProductDialog(
                              context,
                              productNotifier,
                            )
                          : null,
                    );
                  }

                  return Card(
                    child: DataTable2(
                      columnSpacing: 16,
                      horizontalMargin: 16,
                      minWidth: 800,
                      headingRowColor: WidgetStateProperty.all(
                        colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.5,
                        ),
                      ),
                      columns: const [
                        DataColumn2(label: Text('Name'), size: ColumnSize.L),
                        DataColumn2(label: Text('Schema')),
                        DataColumn2(
                          label: Text('Description'),
                          size: ColumnSize.L,
                        ),
                        DataColumn2(label: Text('Status'), size: ColumnSize.S),
                        DataColumn2(label: Text('Created')),
                        DataColumn2(
                          label: Text('Actions'),
                          size: ColumnSize.S,
                          fixedWidth: 140,
                        ),
                      ],
                      rows: filteredProducts
                          .map(
                            (product) => DataRow2(
                              cells: [
                                DataCell(
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: colorScheme.primaryContainer,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.inventory_2,
                                          size: 20,
                                          color: colorScheme.onPrimaryContainer,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          product.name,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                          overflow: TextOverflow.ellipsis,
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
                                      product.schemaName,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: colorScheme
                                                .onSecondaryContainer,
                                            fontFamily: 'monospace',
                                          ),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    product.description ?? '-',
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ),
                                DataCell(
                                  _buildStatusChip(
                                    product.isActive,
                                    colorScheme,
                                  ),
                                ),
                                DataCell(Text(_formatDate(product.createdAt))),
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 36,
                                          minHeight: 36,
                                        ),
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                          size: 20,
                                        ),
                                        tooltip: 'Edit',
                                        onPressed: () => _showEditProductDialog(
                                          context,
                                          productNotifier,
                                          product,
                                        ),
                                      ),
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 36,
                                          minHeight: 36,
                                        ),
                                        icon: Icon(
                                          product.isActive
                                              ? Icons.toggle_on
                                              : Icons.toggle_off,
                                          size: 24,
                                          color: product.isActive
                                              ? colorScheme.primary
                                              : colorScheme.outline,
                                        ),
                                        tooltip: product.isActive
                                            ? 'Deactivate'
                                            : 'Activate',
                                        onPressed: () => _toggleProductStatus(
                                          productNotifier,
                                          product,
                                        ),
                                      ),
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 36,
                                          minHeight: 36,
                                        ),
                                        icon: Icon(
                                          Icons.delete_outline,
                                          size: 20,
                                          color: colorScheme.error,
                                        ),
                                        tooltip: 'Delete',
                                        onPressed: () =>
                                            _showDeleteConfirmation(
                                              context,
                                              productNotifier,
                                              product,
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

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _showCreateProductDialog(
    BuildContext context,
    ProductNotifier notifier,
  ) async {
    final nameController = TextEditingController();
    final schemaController = TextEditingController();
    final descriptionController = TextEditingController();
    var isActive = true;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.add_box_outlined),
              SizedBox(width: 12),
              Text('Create Product'),
            ],
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Product Name',
                    hintText: 'e.g., SMS Gateway',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.inventory_2),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: schemaController,
                  decoration: const InputDecoration(
                    labelText: 'Schema Name',
                    hintText: 'e.g., sms_gateway',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.schema),
                    helperText:
                        'PostgreSQL schema identifier (lowercase, underscores)',
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    hintText: 'Brief description of the product',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.description),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Active'),
                  subtitle: const Text(
                    'Product is available for subscriptions',
                  ),
                  value: isActive,
                  onChanged: (value) => setDialogState(() => isActive = value),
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

    if ((result ?? false) && mounted) {
      if (nameController.text.isEmpty || schemaController.text.isEmpty) {
        _showSnackBar('Name and Schema are required', isError: true);
        return;
      }

      final product = await notifier.createProduct(
        name: nameController.text,
        schemaName: schemaController.text.toLowerCase().replaceAll(' ', '_'),
        description: descriptionController.text.isEmpty
            ? null
            : descriptionController.text,
        isActive: isActive,
      );

      if (product != null) {
        _showSnackBar('Product "${product.name}" created successfully');
      } else {
        _showSnackBar('Failed to create product', isError: true);
      }
    }

    nameController.dispose();
    schemaController.dispose();
    descriptionController.dispose();
  }

  Future<void> _showEditProductDialog(
    BuildContext context,
    ProductNotifier notifier,
    ProductModel product,
  ) async {
    final nameController = TextEditingController(text: product.name);
    final descriptionController = TextEditingController(
      text: product.description,
    );
    var isActive = product.isActive;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.edit),
              SizedBox(width: 12),
              Text('Edit Product'),
            ],
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Product Name',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.inventory_2),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),
                TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: 'Schema Name',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.schema),
                    helperText: 'Schema cannot be changed',
                    hintText: product.schemaName,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.description),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Active'),
                  subtitle: const Text(
                    'Product is available for subscriptions',
                  ),
                  value: isActive,
                  onChanged: (value) => setDialogState(() => isActive = value),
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
              icon: const Icon(Icons.save),
              label: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if ((result ?? false) && mounted) {
      final updated = await notifier.updateProduct(
        id: product.id,
        name: nameController.text != product.name ? nameController.text : null,
        description: descriptionController.text != product.description
            ? descriptionController.text
            : null,
        isActive: isActive != product.isActive ? isActive : null,
      );

      if (updated != null) {
        _showSnackBar('Product "${updated.name}" updated successfully');
      } else {
        _showSnackBar('Failed to update product', isError: true);
      }
    }

    nameController.dispose();
    descriptionController.dispose();
  }

  Future<void> _toggleProductStatus(
    ProductNotifier notifier,
    ProductModel product,
  ) async {
    final updated = await notifier.toggleProductStatus(
      product.id,
      !product.isActive,
    );

    if (updated != null) {
      _showSnackBar(
        'Product "${updated.name}" ${updated.isActive ? 'activated' : 'deactivated'}',
      );
    } else {
      _showSnackBar('Failed to update product status', isError: true);
    }
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    ProductNotifier notifier,
    ProductModel product,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.warning_amber_rounded,
          color: Theme.of(context).colorScheme.error,
          size: 48,
        ),
        title: const Text('Delete Product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Are you sure you want to delete "${product.name}"?'),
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
                      'This action cannot be undone. All associated subscriptions may be affected.',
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

    if ((result ?? false) && mounted) {
      final success = await notifier.deleteProduct(product.id);

      if (success) {
        _showSnackBar('Product "${product.name}" deleted');
      } else {
        _showSnackBar('Failed to delete product', isError: true);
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
