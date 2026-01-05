import 'package:techwareafricaadimn/data/models/notification_model.dart';
import 'package:techwareafricaadimn/data/services/supabase_service.dart';

/// Repository for notifications
class NotificationRepository {
  NotificationRepository({SupabaseService? supabaseService})
    : _supabase = supabaseService ?? SupabaseService.instance;

  final SupabaseService _supabase;
  static const String _tableName = 'notifications';

  /// Get all notifications for the current user
  Future<List<NotificationModel>> getNotifications({
    bool unreadOnly = false,
    int limit = 50,
  }) async {
    try {
      final userId = _supabase.currentUser?.id;
      if (userId == null) return [];

      var query = _supabase
          .from(_tableName)
          .select()
          .or('user_id.eq.$userId,user_id.is.null')
          .eq('is_dismissed', false);

      if (unreadOnly) {
        query = query.eq('is_read', false);
      }

      final data = await query
          .order('created_at', ascending: false)
          .limit(limit);

      return (data as List<dynamic>)
          .map(
            (json) => NotificationModel.fromJson(json as Map<String, dynamic>),
          )
          .where((n) => !n.isExpired)
          .toList();
    } catch (e) {
      print('Error fetching notifications: $e');
      // Return empty list if table doesn't exist yet
      return [];
    }
  }

  /// Get unread notification count
  Future<int> getUnreadCount() async {
    try {
      final userId = _supabase.currentUser?.id;
      if (userId == null) return 0;

      final data = await _supabase
          .from(_tableName)
          .select('id')
          .or('user_id.eq.$userId,user_id.is.null')
          .eq('is_read', false)
          .eq('is_dismissed', false)
          .count();

      return data.count;
    } catch (e) {
      print('Error getting unread count: $e');
      return 0;
    }
  }

  /// Mark a notification as read
  Future<void> markAsRead(String id) async {
    try {
      await _supabase.from(_tableName).update({'is_read': true}).eq('id', id);
    } catch (e) {
      print('Error marking notification as read: $e');
    }
  }

  /// Mark all notifications as read
  Future<void> markAllAsRead() async {
    try {
      final userId = _supabase.currentUser?.id;
      if (userId == null) return;

      await _supabase
          .from(_tableName)
          .update({'is_read': true})
          .or('user_id.eq.$userId,user_id.is.null')
          .eq('is_read', false);
    } catch (e) {
      print('Error marking all as read: $e');
    }
  }

  /// Dismiss a notification
  Future<void> dismiss(String id) async {
    try {
      await _supabase
          .from(_tableName)
          .update({'is_dismissed': true})
          .eq('id', id);
    } catch (e) {
      print('Error dismissing notification: $e');
    }
  }

  /// Create a notification
  Future<void> createNotification({
    required String title,
    required String message,
    String type = 'info',
    String priority = 'medium',
    String? userId,
    String? actionUrl,
    String? actionLabel,
    String? entityType,
    String? entityId,
    Duration? expiresIn,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      await _supabase.from(_tableName).insert({
        'title': title,
        'message': message,
        'type': type,
        'priority': priority,
        'user_id': userId,
        'action_url': actionUrl,
        'action_label': actionLabel,
        'entity_type': entityType,
        'entity_id': entityId,
        'expires_at': expiresIn != null
            ? DateTime.now().add(expiresIn).toUtc().toIso8601String()
            : null,
        'metadata': metadata,
        'created_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (e) {
      print('Error creating notification: $e');
    }
  }

  /// Create subscription expiry alert
  Future<void> createExpiryAlert({
    required String subscriptionId,
    required String clientName,
    required String productName,
    required DateTime expiryDate,
    required int daysRemaining,
  }) async {
    final priority = daysRemaining <= 3
        ? 'critical'
        : daysRemaining <= 7
        ? 'high'
        : 'medium';
    final type = daysRemaining <= 3 ? 'alert' : 'warning';

    await createNotification(
      title: 'Subscription Expiring Soon',
      message:
          '$clientName\'s $productName subscription expires in $daysRemaining days',
      type: type,
      priority: priority,
      entityType: 'subscription',
      entityId: subscriptionId,
      actionUrl: '/subscriptions/$subscriptionId',
      actionLabel: 'View Subscription',
      expiresIn: Duration(days: daysRemaining + 1),
    );
  }

  /// Create system notification (for all admins)
  Future<void> createSystemNotification({
    required String title,
    required String message,
    String type = 'info',
    String? actionUrl,
  }) async {
    await createNotification(
      title: title,
      message: message,
      type: type,
      priority: 'high',
      userId: null, // null = visible to all
      actionUrl: actionUrl,
    );
  }

  /// Get notification preferences
  Future<NotificationPreferences> getPreferences() async {
    try {
      final userId = _supabase.currentUser?.id;
      if (userId == null) return const NotificationPreferences();

      final data = await _supabase
          .from('user_preferences')
          .select('notification_preferences')
          .eq('user_id', userId)
          .maybeSingle();

      if (data == null || data['notification_preferences'] == null) {
        return const NotificationPreferences();
      }

      return NotificationPreferences.fromJson(
        data['notification_preferences'] as Map<String, dynamic>,
      );
    } catch (e) {
      print('Error fetching preferences: $e');
      return const NotificationPreferences();
    }
  }

  /// Update notification preferences
  Future<void> updatePreferences(NotificationPreferences preferences) async {
    try {
      final userId = _supabase.currentUser?.id;
      if (userId == null) return;

      await _supabase.from('user_preferences').upsert({
        'user_id': userId,
        'notification_preferences': preferences.toJson(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (e) {
      print('Error updating preferences: $e');
    }
  }

  /// Check and create expiring subscription alerts
  Future<void> checkExpiringSubscriptions() async {
    try {
      final now = DateTime.now();
      final warningDate = now.add(const Duration(days: 7));

      final subscriptions = await _supabase
          .from('product_subscriptions')
          .select(
            'id, client_id, product_id, end_date, clients(name), products(name)',
          )
          .eq('status', 'active')
          .lte('end_date', warningDate.toIso8601String())
          .gte('end_date', now.toIso8601String());

      for (final sub in subscriptions as List<dynamic>) {
        final subMap = sub as Map<String, dynamic>;
        final endDate = DateTime.parse(subMap['end_date'] as String);
        final daysRemaining = endDate.difference(now).inDays;
        final clientsData = subMap['clients'] as Map<String, dynamic>?;
        final productsData = subMap['products'] as Map<String, dynamic>?;
        final clientName = clientsData?['name'] as String? ?? 'Unknown Client';
        final productName =
            productsData?['name'] as String? ?? 'Unknown Product';

        await createExpiryAlert(
          subscriptionId: subMap['id'] as String,
          clientName: clientName,
          productName: productName,
          expiryDate: endDate,
          daysRemaining: daysRemaining,
        );
      }
    } catch (e) {
      print('Error checking expiring subscriptions: $e');
    }
  }
}
