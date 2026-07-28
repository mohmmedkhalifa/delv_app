import '../entities/notification.dart';

abstract class NotificationRepository {
  Future<({List<NotificationEntity> notifications, int total, int page, int limit, int totalPages, bool hasMore})> getNotifications({
    int page = 1,
  });
  Future<int> getUnreadCount();
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
}
