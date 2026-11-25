/// Permission constants for role-based access control
class Permissions {
  Permissions._();

  // Dashboard
  static const String dashboardView = 'dashboard.view';
  static const String dashboardStats = 'dashboard.stats';

  // Products
  static const String productsView = 'products.view';
  static const String productsManage = 'products.manage';
  static const String productsCreate = 'products.create';
  static const String productsEdit = 'products.edit';
  static const String productsDelete = 'products.delete';
  static const String productsActivate = 'products.activate';

  // Clients
  static const String clientsView = 'clients.view';
  static const String clientsManage = 'clients.manage';
  static const String clientsCreate = 'clients.create';
  static const String clientsEdit = 'clients.edit';
  static const String clientsDelete = 'clients.delete';
  static const String clientsSuspend = 'clients.suspend';

  // Users
  static const String usersView = 'users.view';
  static const String usersManage = 'users.manage';
  static const String usersCreate = 'users.create';
  static const String usersEdit = 'users.edit';
  static const String usersDelete = 'users.delete';
  static const String usersImpersonate = 'users.impersonate';

  // Subscriptions
  static const String subscriptionsView = 'subscriptions.view';
  static const String subscriptionsManage = 'subscriptions.manage';
  static const String subscriptionsCreate = 'subscriptions.create';
  static const String subscriptionsEdit = 'subscriptions.edit';
  static const String subscriptionsCancel = 'subscriptions.cancel';

  // Analytics
  static const String analyticsView = 'analytics.view';
  static const String analyticsExport = 'analytics.export';

  // Settings
  static const String settingsView = 'settings.view';
  static const String settingsManage = 'settings.manage';
  static const String settingsAdmins = 'settings.admins';
  static const String settingsBranding = 'settings.branding';
  static const String settingsBackup = 'settings.backup';

  // Audit Logs
  static const String logsView = 'logs.view';
  static const String logsExport = 'logs.export';

  // SMS Gateway Pro
  static const String smsGatewayView = 'sms_gateway.view';
  static const String smsGatewayManage = 'sms_gateway.manage';

  // Super Admin Only
  static const String superAdminAccess = 'super_admin.access';
}

/// Global role definitions
enum GlobalRole {
  superAdmin('super_admin', 'Super Admin'),
  admin('admin', 'Admin'),
  support('support', 'Support'),
  billing('billing', 'Billing'),
  employee('employee', 'Employee');

  const GlobalRole(this.value, this.displayName);
  final String value;
  final String displayName;
}

/// Product-level role definitions
enum ProductRole {
  productAdmin('product_admin', 'Product Admin'),
  productStaff('product_staff', 'Product Staff'),
  viewer('viewer', 'Viewer');

  const ProductRole(this.value, this.displayName);
  final String value;
  final String displayName;
}

/// Permission sets for each role
class RolePermissions {
  RolePermissions._();

  static const List<String> superAdminPermissions = [
    Permissions.superAdminAccess,
    ...adminPermissions,
  ];

  static const List<String> adminPermissions = [
    Permissions.dashboardView,
    Permissions.dashboardStats,
    Permissions.productsView,
    Permissions.productsManage,
    Permissions.productsCreate,
    Permissions.productsEdit,
    Permissions.productsDelete,
    Permissions.productsActivate,
    Permissions.clientsView,
    Permissions.clientsManage,
    Permissions.clientsCreate,
    Permissions.clientsEdit,
    Permissions.clientsDelete,
    Permissions.clientsSuspend,
    Permissions.usersView,
    Permissions.usersManage,
    Permissions.usersCreate,
    Permissions.usersEdit,
    Permissions.usersDelete,
    Permissions.subscriptionsView,
    Permissions.subscriptionsManage,
    Permissions.subscriptionsCreate,
    Permissions.subscriptionsEdit,
    Permissions.subscriptionsCancel,
    Permissions.analyticsView,
    Permissions.analyticsExport,
    Permissions.settingsView,
    Permissions.settingsManage,
    Permissions.logsView,
    Permissions.logsExport,
    Permissions.smsGatewayView,
    Permissions.smsGatewayManage,
  ];

  static const List<String> supportPermissions = [
    Permissions.dashboardView,
    Permissions.productsView,
    Permissions.clientsView,
    Permissions.usersView,
    Permissions.subscriptionsView,
    Permissions.logsView,
    Permissions.smsGatewayView,
  ];

  static const List<String> billingPermissions = [
    Permissions.dashboardView,
    Permissions.dashboardStats,
    Permissions.clientsView,
    Permissions.subscriptionsView,
    Permissions.subscriptionsManage,
    Permissions.subscriptionsCreate,
    Permissions.subscriptionsEdit,
    Permissions.subscriptionsCancel,
    Permissions.analyticsView,
  ];

  static const List<String> employeePermissions = [Permissions.dashboardView];

  static List<String> getPermissionsForRole(GlobalRole role) {
    switch (role) {
      case GlobalRole.superAdmin:
        return superAdminPermissions;
      case GlobalRole.admin:
        return adminPermissions;
      case GlobalRole.support:
        return supportPermissions;
      case GlobalRole.billing:
        return billingPermissions;
      case GlobalRole.employee:
        return employeePermissions;
    }
  }
}
