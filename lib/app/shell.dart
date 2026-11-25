import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:techwareafricaadimn/app/routes.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/constants/permission_constants.dart';
import 'package:techwareafricaadimn/core/utils/extensions.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/state/auth_provider.dart';
import 'package:techwareafricaadimn/state/permissions_provider.dart';
import 'package:techwareafricaadimn/state/theme_provider.dart';
import 'package:techwareafricaadimn/state/user_provider.dart';

/// Navigation item model
class NavItem {
  const NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.route,
    this.permission,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String route;
  final String? permission;
}

/// Navigation items
const List<NavItem> _navItems = [
  NavItem(
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard,
    route: Routes.dashboard,
    permission: Permissions.dashboardView,
  ),
  NavItem(
    label: 'Products',
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2,
    route: Routes.products,
    permission: Permissions.productsView,
  ),
  NavItem(
    label: 'Clients',
    icon: Icons.business_outlined,
    selectedIcon: Icons.business,
    route: Routes.clients,
    permission: Permissions.clientsView,
  ),
  NavItem(
    label: 'Users',
    icon: Icons.people_outlined,
    selectedIcon: Icons.people,
    route: Routes.users,
    permission: Permissions.usersView,
  ),
  NavItem(
    label: 'Subscriptions',
    icon: Icons.subscriptions_outlined,
    selectedIcon: Icons.subscriptions,
    route: Routes.subscriptions,
    permission: Permissions.subscriptionsView,
  ),
  NavItem(
    label: 'SMS Gateway',
    icon: Icons.sms_outlined,
    selectedIcon: Icons.sms,
    route: Routes.smsGateway,
    permission: Permissions.smsGatewayView,
  ),
  NavItem(
    label: 'Analytics',
    icon: Icons.analytics_outlined,
    selectedIcon: Icons.analytics,
    route: Routes.analytics,
    permission: Permissions.analyticsView,
  ),
  NavItem(
    label: 'Audit Logs',
    icon: Icons.history_outlined,
    selectedIcon: Icons.history,
    route: Routes.auditLogs,
    permission: Permissions.logsView,
  ),
  NavItem(
    label: 'Notifications',
    icon: Icons.notifications_outlined,
    selectedIcon: Icons.notifications,
    route: Routes.notifications,
  ),
  NavItem(
    label: 'Settings',
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings,
    route: Routes.settings,
    permission: Permissions.settingsView,
  ),
];

/// App shell with navigation
class AppShell extends ConsumerStatefulWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  bool _isExpanded = true;

  int _getSelectedIndex(String location) {
    final items = _getAccessibleNavItems();
    for (var i = 0; i < items.length; i++) {
      if (location == items[i].route ||
          (items[i].route != '/' && location.startsWith(items[i].route))) {
        return i;
      }
    }
    return 0;
  }

  List<NavItem> _getAccessibleNavItems() {
    final user = ref.read(currentUserProvider);
    if (user == null) return [];

    // Super admin sees all
    if (user.isSuperAdmin) return _navItems;

    // Filter by permissions
    return _navItems.where((item) {
      if (item.permission == null) return true;
      return ref.read(hasPermissionProvider(item.permission!));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final items = _getAccessibleNavItems();
    final selectedIndex = _getSelectedIndex(location);
    final isDesktop = context.isDesktop;
    final isTablet = context.isTablet;

    if (context.isMobile) {
      return _MobileLayout(
        items: items,
        selectedIndex: selectedIndex,
        child: widget.child,
      );
    }

    return Scaffold(
      body: Row(
        children: [
          // Navigation Rail / Sidebar
          _Sidebar(
            items: items,
            selectedIndex: selectedIndex,
            isExpanded: isDesktop && _isExpanded,
            onToggle: isDesktop
                ? () => setState(() => _isExpanded = !_isExpanded)
                : null,
          ),

          // Vertical divider
          const VerticalDivider(width: 1, thickness: 1),

          // Main content
          Expanded(
            child: Column(
              children: [
                _AppBar(
                  isExpanded: isDesktop && _isExpanded,
                  onMenuPressed: isTablet
                      ? () => Scaffold.of(context).openDrawer()
                      : null,
                ),
                const Divider(height: 1),
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
      drawer: isTablet
          ? Drawer(
              child: _Sidebar(
                items: items,
                selectedIndex: selectedIndex,
                isExpanded: true,
                isDrawer: true,
              ),
            )
          : null,
    );
  }
}

/// Sidebar navigation
class _Sidebar extends ConsumerWidget {
  const _Sidebar({
    required this.items,
    required this.selectedIndex,
    required this.isExpanded,
    this.onToggle,
    this.isDrawer = false,
  });

  final List<NavItem> items;
  final int selectedIndex;
  final bool isExpanded;
  final VoidCallback? onToggle;
  final bool isDrawer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isExpanded ? 250 : 72,
      color: isDark ? AppColors.surfaceDark : AppColors.primary,
      child: Column(
        children: [
          // Logo
          Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.dashboard_customize,
                    color: AppColors.white,
                    size: 24,
                  ),
                ),
                if (isExpanded) ...[
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'TechWareAfrica',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Navigation items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isSelected = index == selectedIndex;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        context.go(item.route);
                        if (isDrawer) {
                          Navigator.of(context).pop();
                        }
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: EdgeInsets.symmetric(
                          horizontal: isExpanded ? 12 : 0,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.accent.withValues(alpha: 0.2)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: isExpanded
                              ? MainAxisAlignment.start
                              : MainAxisAlignment.center,
                          children: [
                            Icon(
                              isSelected ? item.selectedIcon : item.icon,
                              color: isSelected
                                  ? AppColors.accent
                                  : AppColors.white.withValues(alpha: 0.7),
                              size: 22,
                            ),
                            if (isExpanded) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  item.label,
                                  style: TextStyle(
                                    color: isSelected
                                        ? AppColors.accent
                                        : AppColors.white.withValues(
                                            alpha: 0.9,
                                          ),
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Collapse toggle
          if (onToggle != null) ...[
            const Divider(color: AppColors.grey700),
            Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton(
                onPressed: onToggle,
                icon: Icon(
                  isExpanded ? Icons.chevron_left : Icons.chevron_right,
                  color: AppColors.white.withValues(alpha: 0.7),
                ),
                tooltip: isExpanded ? 'Collapse' : 'Expand',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// App bar
class _AppBar extends ConsumerWidget {
  const _AppBar({required this.isExpanded, this.onMenuPressed});

  final bool isExpanded;
  final VoidCallback? onMenuPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (onMenuPressed != null)
            IconButton(onPressed: onMenuPressed, icon: const Icon(Icons.menu)),
          const Spacer(),

          // Theme toggle
          IconButton(
            onPressed: () => ref.read(themeModeProvider.notifier).toggleTheme(),
            icon: Icon(
              themeMode == ThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            tooltip: 'Toggle theme',
          ),

          const SizedBox(width: 8),

          // Notifications
          IconButton(
            onPressed: () {},
            icon: const Badge(
              smallSize: 8,
              child: Icon(Icons.notifications_outlined),
            ),
            tooltip: 'Notifications',
          ),

          const SizedBox(width: 16),

          // User menu
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            child: Row(
              children: [
                UserAvatar(name: user?.fullName),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.displayName ?? 'User',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      user?.role.replaceAll('_', ' ').toUpperCase() ?? '',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down),
              ],
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Profile'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: ListTile(
                  leading: Icon(Icons.settings_outlined),
                  title: Text('Settings'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: ListTile(
                  leading: Icon(Icons.logout, color: AppColors.error),
                  title: Text(
                    'Logout',
                    style: TextStyle(color: AppColors.error),
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
            onSelected: (value) {
              switch (value) {
                case 'profile':
                  // TODO: Navigate to profile
                  break;
                case 'settings':
                  context.go(Routes.settings);
                case 'logout':
                  ref.read(authProvider.notifier).signOut();
              }
            },
          ),
        ],
      ),
    );
  }
}

/// Mobile layout with bottom navigation
class _MobileLayout extends StatelessWidget {
  const _MobileLayout({
    required this.items,
    required this.selectedIndex,
    required this.child,
  });

  final List<NavItem> items;
  final int selectedIndex;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Take first 5 items for bottom nav
    final bottomItems = items.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('TechWareAfrica Admin'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Badge(
              smallSize: 8,
              child: Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex.clamp(0, bottomItems.length - 1),
        onDestinationSelected: (index) {
          context.go(bottomItems[index].route);
        },
        destinations: bottomItems
            .map(
              (item) => NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: AppColors.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.dashboard_customize,
                      color: AppColors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'TechWareAfrica Admin',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ...items.map(
              (item) => ListTile(
                leading: Icon(
                  items.indexOf(item) == selectedIndex
                      ? item.selectedIcon
                      : item.icon,
                ),
                title: Text(item.label),
                selected: items.indexOf(item) == selectedIndex,
                onTap: () {
                  context.go(item.route);
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
