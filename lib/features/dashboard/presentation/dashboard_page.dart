import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/utils/helpers.dart' as app_utils;
import 'package:techwareafricaadimn/core/widgets/cards.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/loading.dart';
import 'package:techwareafricaadimn/data/models/dashboard_stats.dart';
import 'package:techwareafricaadimn/data/repositories/dashboard_repository.dart';
import 'package:techwareafricaadimn/state/user_provider.dart';

/// Dashboard repository provider
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository();
});

/// Dashboard stats provider
final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  final repository = ref.watch(dashboardRepositoryProvider);
  return repository.getStats();
});

/// Recent activity provider
final recentActivityProvider = FutureProvider<List<RecentActivity>>((
  ref,
) async {
  final repository = ref.watch(dashboardRepositoryProvider);
  return repository.getRecentActivity();
});

/// Dashboard page
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final statsAsync = ref.watch(dashboardStatsProvider);
    final activityAsync = ref.watch(recentActivityProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(dashboardStatsProvider);
          ref.invalidate(recentActivityProvider);
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              PageHeader(
                title: 'Welcome back, ${user?.displayName ?? 'Admin'}!',
                subtitle: 'Here\'s what\'s happening with your business today.',
              ),
              const SizedBox(height: 24),

              // Stats cards
              statsAsync.when(
                data: (stats) => _StatsGrid(stats: stats),
                loading: () => const _StatsGridSkeleton(),
                error: (error, _) => Center(child: Text('Error: $error')),
              ),

              const SizedBox(height: 32),

              // Quick actions and recent activity
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 900) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: _RecentActivityCard(
                            activityAsync: activityAsync,
                          ),
                        ),
                        const SizedBox(width: 24),
                        const Expanded(child: _QuickActionsCard()),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      const _QuickActionsCard(),
                      const SizedBox(height: 24),
                      _RecentActivityCard(activityAsync: activityAsync),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Stats grid widget
class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.stats});

  final DashboardStats stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 1200
            ? 4
            : constraints.maxWidth >= 800
            ? 2
            : 1;

        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: [
            StatCard(
              title: 'Total Products',
              value: stats.totalProducts.toString(),
              icon: Icons.inventory_2_outlined,
              subtitle: '${stats.activeProducts} active',
              color: AppColors.info,
            ),
            StatCard(
              title: 'Total Clients',
              value: stats.totalClients.toString(),
              icon: Icons.business_outlined,
              subtitle: '+${stats.newClientsThisMonth} this month',
              trend:
                  '+${((stats.newClientsThisMonth / (stats.totalClients == 0 ? 1 : stats.totalClients)) * 100).toStringAsFixed(1)}%',
              trendUp: true,
              color: AppColors.success,
            ),
            StatCard(
              title: 'Total Users',
              value: stats.totalUsers.toString(),
              icon: Icons.people_outlined,
              subtitle: '${stats.activeUsers} active',
              trend: '+${stats.newUsersThisMonth}',
              trendUp: true,
              color: AppColors.accent,
            ),
            StatCard(
              title: 'Monthly Revenue',
              value: app_utils.NumberUtils.formatCurrency(stats.monthlyRevenue),
              icon: Icons.payments_outlined,
              trend:
                  '${stats.revenueGrowth >= 0 ? '+' : ''}${stats.revenueGrowth.toStringAsFixed(1)}%',
              trendUp: stats.revenueGrowth >= 0,
              color: AppColors.primary,
            ),
          ],
        );
      },
    );
  }
}

/// Stats grid skeleton
class _StatsGridSkeleton extends StatelessWidget {
  const _StatsGridSkeleton();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 1200
            ? 4
            : constraints.maxWidth >= 800
            ? 2
            : 1;

        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: List.generate(
            4,
            (index) => Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SkeletonLoader(width: 48, height: 48),
                    const SizedBox(height: 16),
                    const SkeletonLoader(width: 100, height: 32),
                    const SizedBox(height: 8),
                    SkeletonLoader(width: 80, height: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Quick actions card
class _QuickActionsCard extends StatelessWidget {
  const _QuickActionsCard();

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      title: 'Quick Actions',
      icon: Icons.flash_on,
      child: Column(
        children: [
          _QuickActionTile(
            icon: Icons.add_business,
            title: 'Add New Client',
            onTap: () {},
          ),
          _QuickActionTile(
            icon: Icons.person_add,
            title: 'Create User',
            onTap: () {},
          ),
          _QuickActionTile(
            icon: Icons.add_card,
            title: 'New Subscription',
            onTap: () {},
          ),
          _QuickActionTile(
            icon: Icons.assessment,
            title: 'View Reports',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.accent, size: 20),
      ),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}

/// Recent activity card
class _RecentActivityCard extends StatelessWidget {
  const _RecentActivityCard({required this.activityAsync});

  final AsyncValue<List<RecentActivity>> activityAsync;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      title: 'Recent Activity',
      icon: Icons.history,
      actions: [TextButton(onPressed: () {}, child: const Text('View All'))],
      padding: EdgeInsets.zero,
      child: activityAsync.when(
        data: (activities) {
          if (activities.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: Text('No recent activity'),
            );
          }

          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final activity = activities[index];
              return ListTile(
                leading: _getActivityIcon(activity.type),
                title: Text(activity.description),
                subtitle: Text(
                  '${activity.userName ?? 'System'} • ${app_utils.AppDateUtils.getRelativeTime(activity.timestamp)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              );
            },
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.all(24),
          child: LoadingIndicator(),
        ),
        error: (error, _) => Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Error: $error'),
        ),
      ),
    );
  }

  Widget _getActivityIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'client_created':
        icon = Icons.business;
        color = AppColors.success;
      case 'user_login':
        icon = Icons.login;
        color = AppColors.info;
      case 'subscription_renewed':
        icon = Icons.autorenew;
        color = AppColors.accent;
      case 'product_activated':
        icon = Icons.check_circle;
        color = AppColors.success;
      default:
        icon = Icons.notifications;
        color = AppColors.grey500;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}
