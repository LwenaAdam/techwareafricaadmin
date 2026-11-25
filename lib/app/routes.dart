import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:techwareafricaadimn/app/shell.dart';
import 'package:techwareafricaadimn/data/models/auth_state.dart';
import 'package:techwareafricaadimn/features/analytics/presentation/analytics_page.dart';
import 'package:techwareafricaadimn/features/audit_logs/presentation/audit_logs_page.dart';
import 'package:techwareafricaadimn/features/auth/presentation/forgot_password_page.dart';
import 'package:techwareafricaadimn/features/auth/presentation/login_page.dart';
import 'package:techwareafricaadimn/features/clients/presentation/clients_page.dart';
import 'package:techwareafricaadimn/features/dashboard/presentation/dashboard_page.dart';
import 'package:techwareafricaadimn/features/notifications/presentation/notifications_page.dart';
import 'package:techwareafricaadimn/features/products/presentation/products_page.dart';
import 'package:techwareafricaadimn/features/settings/presentation/settings_page.dart';
import 'package:techwareafricaadimn/features/sms_gateway/presentation/sms_gateway_admin_page.dart';
import 'package:techwareafricaadimn/features/subscriptions/presentation/subscriptions_page.dart';
import 'package:techwareafricaadimn/features/users/presentation/users_page.dart';
import 'package:techwareafricaadimn/state/auth_provider.dart';

/// Route names
class Routes {
  Routes._();

  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/';
  static const String products = '/products';
  static const String clients = '/clients';
  static const String users = '/users';
  static const String subscriptions = '/subscriptions';
  static const String analytics = '/analytics';
  static const String smsGateway = '/sms-gateway';
  static const String auditLogs = '/audit-logs';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
}

/// Navigation key
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

/// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.dashboard,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isAuthenticated = authState is AuthAuthenticated;
      final isLoggingIn =
          state.matchedLocation == Routes.login ||
          state.matchedLocation == Routes.forgotPassword;

      // If not authenticated and not on login page, redirect to login
      if (!isAuthenticated && !isLoggingIn) {
        return Routes.login;
      }

      // If authenticated and on login page, redirect to dashboard
      if (isAuthenticated && isLoggingIn) {
        return Routes.dashboard;
      }

      return null;
    },
    routes: [
      // Auth routes (outside shell)
      GoRoute(
        path: Routes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: Routes.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // Shell route (main app layout)
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: Routes.dashboard,
            name: 'dashboard',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DashboardPage()),
          ),
          GoRoute(
            path: Routes.products,
            name: 'products',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ProductsPage()),
          ),
          GoRoute(
            path: Routes.clients,
            name: 'clients',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ClientsPage()),
          ),
          GoRoute(
            path: Routes.users,
            name: 'users',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: UsersPage()),
          ),
          GoRoute(
            path: Routes.subscriptions,
            name: 'subscriptions',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SubscriptionsPage()),
          ),
          GoRoute(
            path: Routes.analytics,
            name: 'analytics',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AnalyticsPage()),
          ),
          GoRoute(
            path: Routes.smsGateway,
            name: 'smsGateway',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SmsGatewayAdminPage()),
          ),
          GoRoute(
            path: Routes.auditLogs,
            name: 'auditLogs',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AuditLogsPage()),
          ),
          GoRoute(
            path: Routes.notifications,
            name: 'notifications',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: NotificationsPage()),
          ),
          GoRoute(
            path: Routes.settings,
            name: 'settings',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SettingsPage()),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(state.matchedLocation),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(Routes.dashboard),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});
