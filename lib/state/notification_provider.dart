import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/notification_model.dart';
import 'package:techwareafricaadimn/data/repositories/notification_repository.dart';

/// Notification repository provider
final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository();
});

/// Notifications list provider
final notificationsProvider = FutureProvider<List<NotificationModel>>((
  ref,
) async {
  final repository = ref.watch(notificationRepositoryProvider);
  return repository.getNotifications();
});

/// Unread notifications provider
final unreadNotificationsProvider = FutureProvider<List<NotificationModel>>((
  ref,
) async {
  final repository = ref.watch(notificationRepositoryProvider);
  return repository.getNotifications(unreadOnly: true);
});

/// Unread notification count provider
final unreadNotificationCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(notificationRepositoryProvider);
  return repository.getUnreadCount();
});

/// Notification preferences provider
final notificationPreferencesProvider = FutureProvider<NotificationPreferences>(
  (ref) async {
    final repository = ref.watch(notificationRepositoryProvider);
    return repository.getPreferences();
  },
);

/// Notifications notifier for managing notification state
class NotificationsNotifier
    extends StateNotifier<AsyncValue<List<NotificationModel>>> {
  NotificationsNotifier(this._repository, this._ref)
    : super(const AsyncValue.loading()) {
    loadNotifications();
  }

  final NotificationRepository _repository;
  final Ref _ref;

  Future<void> loadNotifications() async {
    state = const AsyncValue.loading();
    try {
      final notifications = await _repository.getNotifications();
      state = AsyncValue.data(notifications);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> refresh() async {
    await loadNotifications();
  }

  Future<void> markAsRead(String id) async {
    try {
      await _repository.markAsRead(id);

      // Update local state
      state.whenData((notifications) {
        final updated = notifications.map((n) {
          if (n.id == id) {
            return NotificationModel(
              id: n.id,
              title: n.title,
              message: n.message,
              type: n.type,
              priority: n.priority,
              isRead: true,
              isDismissed: n.isDismissed,
              actionUrl: n.actionUrl,
              actionLabel: n.actionLabel,
              entityType: n.entityType,
              entityId: n.entityId,
              userId: n.userId,
              metadata: n.metadata,
              expiresAt: n.expiresAt,
              createdAt: n.createdAt,
            );
          }
          return n;
        }).toList();
        state = AsyncValue.data(updated);
      });

      // Invalidate count provider
      _ref.invalidate(unreadNotificationCountProvider);
    } catch (e) {
      print('Error marking notification as read: $e');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _repository.markAllAsRead();

      // Update local state
      state.whenData((notifications) {
        final updated = notifications.map((n) {
          return NotificationModel(
            id: n.id,
            title: n.title,
            message: n.message,
            type: n.type,
            priority: n.priority,
            isRead: true,
            isDismissed: n.isDismissed,
            actionUrl: n.actionUrl,
            actionLabel: n.actionLabel,
            entityType: n.entityType,
            entityId: n.entityId,
            userId: n.userId,
            metadata: n.metadata,
            expiresAt: n.expiresAt,
            createdAt: n.createdAt,
          );
        }).toList();
        state = AsyncValue.data(updated);
      });

      // Invalidate count provider
      _ref.invalidate(unreadNotificationCountProvider);
    } catch (e) {
      print('Error marking all notifications as read: $e');
    }
  }

  Future<void> dismiss(String id) async {
    try {
      await _repository.dismiss(id);

      // Remove from local state
      state.whenData((notifications) {
        final updated = notifications.where((n) => n.id != id).toList();
        state = AsyncValue.data(updated);
      });

      // Invalidate count provider
      _ref.invalidate(unreadNotificationCountProvider);
    } catch (e) {
      print('Error dismissing notification: $e');
    }
  }

  Future<void> checkExpiringSubscriptions() async {
    try {
      await _repository.checkExpiringSubscriptions();
      await loadNotifications();
    } catch (e) {
      print('Error checking expiring subscriptions: $e');
    }
  }
}

/// Notifications notifier provider
final notificationsNotifierProvider =
    StateNotifierProvider<
      NotificationsNotifier,
      AsyncValue<List<NotificationModel>>
    >((ref) {
      final repository = ref.watch(notificationRepositoryProvider);
      return NotificationsNotifier(repository, ref);
    });

/// Notification preferences notifier
class NotificationPreferencesNotifier
    extends StateNotifier<AsyncValue<NotificationPreferences>> {
  NotificationPreferencesNotifier(this._repository)
    : super(const AsyncValue.loading()) {
    loadPreferences();
  }

  final NotificationRepository _repository;

  Future<void> loadPreferences() async {
    state = const AsyncValue.loading();
    try {
      final preferences = await _repository.getPreferences();
      state = AsyncValue.data(preferences);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updatePreferences(NotificationPreferences preferences) async {
    try {
      await _repository.updatePreferences(preferences);
      state = AsyncValue.data(preferences);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

/// Notification preferences notifier provider
final notificationPreferencesNotifierProvider =
    StateNotifierProvider<
      NotificationPreferencesNotifier,
      AsyncValue<NotificationPreferences>
    >((ref) {
      final repository = ref.watch(notificationRepositoryProvider);
      return NotificationPreferencesNotifier(repository);
    });
