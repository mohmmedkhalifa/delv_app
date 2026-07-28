import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/notification.dart';
import '../../domain/repositories/notification_repository.dart';

class _MockNotificationRepository implements NotificationRepository {
  final ApiClient _api;

  _MockNotificationRepository(this._api);

  @override
  Future<({List<NotificationEntity> notifications, int total, int page, int limit, int totalPages, bool hasMore})> getNotifications({int page = 1}) async {
    final response =
        await _api.get('/notifications', queryParameters: {'page': page});
    final d = response.data;
    final body = d is Map<String, dynamic> ? d : <String, dynamic>{};
    final list = (body['data'] as List<dynamic>?)?.cast<Map<String, dynamic>>() ?? (d is List<dynamic> ? d.cast<Map<String, dynamic>>() : <Map<String, dynamic>>[]);
    final notifications = list.map((e) => NotificationEntity.fromJson(e)).toList();
    final pagination = body['pagination'] as Map<String, dynamic>? ?? {};
    return (
      notifications: notifications,
      total: body['total'] as int? ?? pagination['total'] as int? ?? notifications.length,
      page: page,
      limit: body['limit'] as int? ?? pagination['limit'] as int? ?? 20,
      totalPages: body['totalPages'] as int? ?? pagination['totalPages'] as int? ?? 1,
      hasMore: body['hasMore'] as bool? ?? pagination['hasMore'] as bool? ?? false,
    );
  }

  @override
  Future<int> getUnreadCount() async {
    final response = await _api.get('/notifications/unread/count');
    return (response.data as Map<String, dynamic>)['count'] as int;
  }

  @override
  Future<void> markAsRead(String id) async {
    await _api.put('/notifications/$id/read');
  }

  @override
  Future<void> markAllAsRead() async {
    await _api.put('/notifications/read-all');
  }
}

class NotificationState {
  final List<NotificationEntity> notifications;
  final int unreadCount;
  final bool isLoading;
  final String? error;

  NotificationState({
    this.notifications = const [],
    this.unreadCount = 0,
    this.isLoading = false,
    this.error,
  });

  NotificationState copyWith({
    List<NotificationEntity>? notifications,
    int? unreadCount,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      NotificationState(
        notifications: notifications ?? this.notifications,
        unreadCount: unreadCount ?? this.unreadCount,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
      );
}

class NotificationNotifier extends StateNotifier<NotificationState> {
  final NotificationRepository _notificationRepository;

  NotificationNotifier(this._notificationRepository)
      : super(NotificationState());

  Future<void> getNotifications({int page = 1}) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final result =
          await _notificationRepository.getNotifications(page: page);
      final notifications = result.notifications;
      final unreadCount = notifications.where((n) => n.isRead != true).length;
      state = state.copyWith(
        notifications: page == 1
            ? notifications
            : [...state.notifications, ...notifications],
        unreadCount: unreadCount,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getUnreadCount() async {
    try {
      final count = await _notificationRepository.getUnreadCount();
      state = state.copyWith(unreadCount: count);
    } catch (_) {}
  }

  Future<void> markAsRead(String id) async {
    try {
      await _notificationRepository.markAsRead(id);
      final updated = state.notifications
          .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
          .toList();
      final unreadCount = updated.where((n) => n.isRead != true).length;
      state = state.copyWith(notifications: updated, unreadCount: unreadCount);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _notificationRepository.markAllAsRead();
      final updated =
          state.notifications.map((n) => n.copyWith(isRead: true)).toList();
      state = state.copyWith(notifications: updated, unreadCount: 0);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }
}

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockNotificationRepository(api);
});

final notificationProvider =
    StateNotifierProvider<NotificationNotifier, NotificationState>((ref) {
  final repo = ref.watch(notificationRepositoryProvider);
  return NotificationNotifier(repo);
});
