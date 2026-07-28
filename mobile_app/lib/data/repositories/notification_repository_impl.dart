import '../../domain/entities/notification.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/remote/notification_remote_datasource.dart';
import '../datasources/local/cache_local_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource _remoteDataSource;
  final CacheLocalDataSource _cacheLocalDataSource;

  NotificationRepositoryImpl(this._remoteDataSource, this._cacheLocalDataSource);

  @override
  Future<({List<NotificationEntity> notifications, int total, int page, int limit, int totalPages, bool hasMore})> getNotifications({
    int page = 1,
  }) async {
    try {
      final response = await _remoteDataSource.getNotifications(page: page);
      final notifications = response.data.map((model) => model.toEntity()).toList();
      await _cacheLocalDataSource.cacheNotifications(response.data);
      return (
        notifications: notifications,
        total: response.meta?.total ?? 0,
        page: response.meta?.page ?? page,
        limit: response.meta?.limit ?? 20,
        totalPages: response.meta?.totalPages ?? 0,
        hasMore: response.meta?.hasMore ?? false,
      );
    } catch (_) {
      final cached = await _cacheLocalDataSource.getCachedNotifications();
      return (
        notifications: cached.map((m) => m.toEntity()).toList(),
        total: cached.length,
        page: 1,
        limit: cached.length,
        totalPages: 1,
        hasMore: false,
      );
    }
  }

  @override
  Future<int> getUnreadCount() async {
    return _remoteDataSource.getUnreadCount();
  }

  @override
  Future<void> markAsRead(String id) async {
    await _remoteDataSource.markAsRead(id);
  }

  @override
  Future<void> markAllAsRead() async {
    await _remoteDataSource.markAllAsRead();
  }
}
