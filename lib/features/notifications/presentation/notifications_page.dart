import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:techwareafricaadimn/core/constants/app_colors.dart';
import 'package:techwareafricaadimn/core/widgets/cards.dart';
import 'package:techwareafricaadimn/core/widgets/common.dart';
import 'package:techwareafricaadimn/core/widgets/empty_states.dart';
import 'package:techwareafricaadimn/data/models/notification_model.dart';
import 'package:techwareafricaadimn/state/notification_provider.dart';

/// Notifications page
class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsNotifierProvider);
    final unreadCount = ref.watch(unreadNotificationCountProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            PageHeader(
              title: 'Notifications',
              subtitle: unreadCount.when(
                data: (count) => count > 0
                    ? 'You have $count unread notifications'
                    : 'All caught up!',
                loading: () => 'Loading...',
                error: (_, __) => 'Error loading count',
              ),
              breadcrumbs: const ['Dashboard', 'Notifications'],
              actions: [
                OutlinedButton.icon(
                  onPressed: () => ref
                      .read(notificationsNotifierProvider.notifier)
                      .refresh(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () => ref
                      .read(notificationsNotifierProvider.notifier)
                      .markAllAsRead(),
                  icon: const Icon(Icons.done_all),
                  label: const Text('Mark All Read'),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () => _showPreferencesDialog(context, ref),
                  icon: const Icon(Icons.settings),
                  label: const Text('Preferences'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Content
            Expanded(
              child: notificationsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text('Error loading notifications: $error'),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () => ref
                            .read(notificationsNotifierProvider.notifier)
                            .refresh(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                data: (notifications) {
                  if (notifications.isEmpty) {
                    return const EmptyState(
                      icon: Icons.notifications_none,
                      title: 'No Notifications',
                      message:
                          'You\'re all caught up! New notifications will appear here.',
                    );
                  }

                  // Group notifications by date
                  final grouped = _groupByDate(notifications);

                  return ListView.builder(
                    itemCount: grouped.length,
                    itemBuilder: (context, index) {
                      final entry = grouped.entries.elementAt(index);
                      return _NotificationGroup(
                        date: entry.key,
                        notifications: entry.value,
                        onMarkAsRead: (id) => ref
                            .read(notificationsNotifierProvider.notifier)
                            .markAsRead(id),
                        onDismiss: (id) => ref
                            .read(notificationsNotifierProvider.notifier)
                            .dismiss(id),
                        onAction: (url) {
                          if (url != null) {
                            context.go(url);
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, List<NotificationModel>> _groupByDate(
    List<NotificationModel> notifications,
  ) {
    final Map<String, List<NotificationModel>> grouped = {};
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    for (final notification in notifications) {
      final date = DateTime(
        notification.createdAt.year,
        notification.createdAt.month,
        notification.createdAt.day,
      );

      String key;
      if (date == today) {
        key = 'Today';
      } else if (date == yesterday) {
        key = 'Yesterday';
      } else if (now.difference(date).inDays < 7) {
        key = DateFormat.EEEE().format(date);
      } else {
        key = DateFormat.yMMMd().format(date);
      }

      grouped.putIfAbsent(key, () => []).add(notification);
    }

    return grouped;
  }

  void _showPreferencesDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => const _PreferencesDialog(),
    );
  }
}

/// Notification group widget
class _NotificationGroup extends StatelessWidget {
  final String date;
  final List<NotificationModel> notifications;
  final Function(String) onMarkAsRead;
  final Function(String) onDismiss;
  final Function(String?) onAction;

  const _NotificationGroup({
    required this.date,
    required this.notifications,
    required this.onMarkAsRead,
    required this.onDismiss,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            date,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ),
        ...notifications.map(
          (notification) => _NotificationCard(
            notification: notification,
            onMarkAsRead: () => onMarkAsRead(notification.id),
            onDismiss: () => onDismiss(notification.id),
            onAction: () => onAction(notification.actionUrl),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

/// Notification card widget
class _NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onMarkAsRead;
  final VoidCallback onDismiss;
  final VoidCallback onAction;

  const _NotificationCard({
    required this.notification,
    required this.onMarkAsRead,
    required this.onDismiss,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _getNotificationColors(notification.notificationType);

    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => onDismiss(),
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        color: notification.isRead
            ? null
            : Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
        child: InkWell(
          onTap: () {
            if (!notification.isRead) {
              onMarkAsRead();
            }
            if (notification.actionUrl != null) {
              onAction();
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(colors.icon, color: colors.foreground, size: 22),
                ),
                const SizedBox(width: 16),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              notification.title,
                              style: TextStyle(
                                fontWeight: notification.isRead
                                    ? FontWeight.w500
                                    : FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            _formatTime(notification.createdAt),
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notification.message,
                        style: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                      if (notification.actionLabel != null) ...[
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: onAction,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(notification.actionLabel!),
                        ),
                      ],
                    ],
                  ),
                ),

                // Unread indicator
                if (!notification.isRead)
                  Container(
                    width: 10,
                    height: 10,
                    margin: const EdgeInsets.only(left: 8, top: 4),
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 1) {
      return 'Just now';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inDays < 1) {
      return '${diff.inHours}h ago';
    } else {
      return DateFormat.Hm().format(dateTime);
    }
  }

  _NotificationColors _getNotificationColors(NotificationType type) {
    switch (type) {
      case NotificationType.success:
        return _NotificationColors(
          background: Colors.green.withOpacity(0.1),
          foreground: Colors.green,
          icon: Icons.check_circle,
        );
      case NotificationType.warning:
        return _NotificationColors(
          background: Colors.orange.withOpacity(0.1),
          foreground: Colors.orange,
          icon: Icons.warning_amber,
        );
      case NotificationType.error:
        return _NotificationColors(
          background: Colors.red.withOpacity(0.1),
          foreground: Colors.red,
          icon: Icons.error,
        );
      case NotificationType.alert:
        return _NotificationColors(
          background: Colors.red.withOpacity(0.1),
          foreground: Colors.red,
          icon: Icons.notification_important,
        );
      default:
        return _NotificationColors(
          background: AppColors.primary.withOpacity(0.1),
          foreground: AppColors.primary,
          icon: Icons.info,
        );
    }
  }
}

class _NotificationColors {
  final Color background;
  final Color foreground;
  final IconData icon;

  const _NotificationColors({
    required this.background,
    required this.foreground,
    required this.icon,
  });
}

/// Notification preferences dialog
class _PreferencesDialog extends ConsumerStatefulWidget {
  const _PreferencesDialog();

  @override
  ConsumerState<_PreferencesDialog> createState() => _PreferencesDialogState();
}

class _PreferencesDialogState extends ConsumerState<_PreferencesDialog> {
  NotificationPreferences _preferences = const NotificationPreferences();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await ref
        .read(notificationRepositoryProvider)
        .getPreferences();
    setState(() {
      _preferences = prefs;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Notification Preferences'),
      content: SizedBox(
        width: 400,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SwitchListTile(
                      title: const Text('Email Notifications'),
                      subtitle: const Text('Receive notifications via email'),
                      value: _preferences.emailNotifications,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: value,
                          pushNotifications: _preferences.pushNotifications,
                          subscriptionAlerts: _preferences.subscriptionAlerts,
                          securityAlerts: _preferences.securityAlerts,
                          systemUpdates: _preferences.systemUpdates,
                          clientActivity: _preferences.clientActivity,
                          userActivity: _preferences.userActivity,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    SwitchListTile(
                      title: const Text('Push Notifications'),
                      subtitle: const Text(
                        'Receive browser push notifications',
                      ),
                      value: _preferences.pushNotifications,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: _preferences.emailNotifications,
                          pushNotifications: value,
                          subscriptionAlerts: _preferences.subscriptionAlerts,
                          securityAlerts: _preferences.securityAlerts,
                          systemUpdates: _preferences.systemUpdates,
                          clientActivity: _preferences.clientActivity,
                          userActivity: _preferences.userActivity,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Subscription Alerts'),
                      subtitle: const Text(
                        'Expiring and expired subscriptions',
                      ),
                      value: _preferences.subscriptionAlerts,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: _preferences.emailNotifications,
                          pushNotifications: _preferences.pushNotifications,
                          subscriptionAlerts: value,
                          securityAlerts: _preferences.securityAlerts,
                          systemUpdates: _preferences.systemUpdates,
                          clientActivity: _preferences.clientActivity,
                          userActivity: _preferences.userActivity,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    SwitchListTile(
                      title: const Text('Security Alerts'),
                      subtitle: const Text(
                        'Login attempts and security events',
                      ),
                      value: _preferences.securityAlerts,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: _preferences.emailNotifications,
                          pushNotifications: _preferences.pushNotifications,
                          subscriptionAlerts: _preferences.subscriptionAlerts,
                          securityAlerts: value,
                          systemUpdates: _preferences.systemUpdates,
                          clientActivity: _preferences.clientActivity,
                          userActivity: _preferences.userActivity,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    SwitchListTile(
                      title: const Text('System Updates'),
                      subtitle: const Text('Product updates and maintenance'),
                      value: _preferences.systemUpdates,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: _preferences.emailNotifications,
                          pushNotifications: _preferences.pushNotifications,
                          subscriptionAlerts: _preferences.subscriptionAlerts,
                          securityAlerts: _preferences.securityAlerts,
                          systemUpdates: value,
                          clientActivity: _preferences.clientActivity,
                          userActivity: _preferences.userActivity,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    SwitchListTile(
                      title: const Text('Client Activity'),
                      subtitle: const Text('New clients and client updates'),
                      value: _preferences.clientActivity,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: _preferences.emailNotifications,
                          pushNotifications: _preferences.pushNotifications,
                          subscriptionAlerts: _preferences.subscriptionAlerts,
                          securityAlerts: _preferences.securityAlerts,
                          systemUpdates: _preferences.systemUpdates,
                          clientActivity: value,
                          userActivity: _preferences.userActivity,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    SwitchListTile(
                      title: const Text('User Activity'),
                      subtitle: const Text('New users and user updates'),
                      value: _preferences.userActivity,
                      onChanged: (value) => setState(() {
                        _preferences = NotificationPreferences(
                          emailNotifications: _preferences.emailNotifications,
                          pushNotifications: _preferences.pushNotifications,
                          subscriptionAlerts: _preferences.subscriptionAlerts,
                          securityAlerts: _preferences.securityAlerts,
                          systemUpdates: _preferences.systemUpdates,
                          clientActivity: _preferences.clientActivity,
                          userActivity: value,
                          digestFrequency: _preferences.digestFrequency,
                        );
                      }),
                    ),
                    const Divider(),
                    ListTile(
                      title: const Text('Email Digest Frequency'),
                      trailing: DropdownButton<String>(
                        value: _preferences.digestFrequency,
                        items: const [
                          DropdownMenuItem(
                            value: 'realtime',
                            child: Text('Real-time'),
                          ),
                          DropdownMenuItem(
                            value: 'daily',
                            child: Text('Daily'),
                          ),
                          DropdownMenuItem(
                            value: 'weekly',
                            child: Text('Weekly'),
                          ),
                          DropdownMenuItem(
                            value: 'never',
                            child: Text('Never'),
                          ),
                        ],
                        onChanged: (value) => setState(() {
                          _preferences = NotificationPreferences(
                            emailNotifications: _preferences.emailNotifications,
                            pushNotifications: _preferences.pushNotifications,
                            subscriptionAlerts: _preferences.subscriptionAlerts,
                            securityAlerts: _preferences.securityAlerts,
                            systemUpdates: _preferences.systemUpdates,
                            clientActivity: _preferences.clientActivity,
                            userActivity: _preferences.userActivity,
                            digestFrequency: value ?? 'daily',
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () async {
            await ref
                .read(notificationPreferencesNotifierProvider.notifier)
                .updatePreferences(_preferences);
            if (context.mounted) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Preferences saved')),
              );
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
