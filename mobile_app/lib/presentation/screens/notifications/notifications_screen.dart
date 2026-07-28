import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/notification.dart';
import '../../providers/notification_provider.dart';

final _notificationsFutureProvider = FutureProvider.autoDispose<List<NotificationEntity>>((ref) async {
  final api = ref.watch(apiClientProvider);
  final res = await api.get('/notifications');
  final d = res.data;
  final list = d is List<dynamic>
      ? d
      : (d is Map<String, dynamic> ? d['data'] as List<dynamic>? ?? d['notifications'] as List<dynamic>? ?? [] : []);
  return list.map((e) => NotificationEntity.fromJson(e as Map<String, dynamic>)).toList();
});

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationProvider.notifier).getNotifications();
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(_notificationsFutureProvider);
    await ref.read(notificationProvider.notifier).getNotifications();
  }

  void _onNotificationTap(NotificationEntity notification) {
    ref.read(notificationProvider.notifier).markAsRead(notification.id);

    final data = notification.data;
    final orderId = data?['orderId'] as String? ?? data?['order_id'] as String?;
    final complaintId = data?['complaintId'] as String? ?? data?['complaint_id'] as String?;

    if (orderId != null) {
      Navigator.pushNamed(context, AppRoutes.customerTrackOrder, arguments: {'orderId': orderId});
    } else if (complaintId != null) {
      Navigator.pushNamed(context, AppRoutes.customerComplaints);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final notifState = ref.watch(notificationProvider);
    final notifAsync = ref.watch(_notificationsFutureProvider);

    final notifications = notifAsync.valueOrNull ?? notifState.notifications;
    final unreadCount = notifState.unreadCount;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الإشعارات',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        actions: [
          if (unreadCount > 0)
            TextButton.icon(
              onPressed: () {
                ref.read(notificationProvider.notifier).markAllAsRead();
              },
              icon: Icon(Icons.done_all, size: 18.sp),
              label: Text(
                'تحديد الكل كمقروء',
                style: TextStyle(fontSize: 13.sp),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: notifAsync.isLoading && notifications.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : notifAsync.hasError && notifications.isEmpty
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.error_outline, size: 64.sp, color: colorScheme.error),
                          SizedBox(height: 16.h),
                          Text('حدث خطأ', style: Theme.of(context).textTheme.titleMedium),
                          SizedBox(height: 8.h),
                          Text(
                            'تعذر تحميل الإشعارات',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                          SizedBox(height: 16.h),
                          FilledButton.icon(
                            onPressed: _refresh,
                            icon: const Icon(Icons.refresh),
                            label: const Text('إعادة المحاولة'),
                          ),
                        ],
                      ),
                    ),
                  )
                : notifications.isEmpty
                    ? Center(
                        child: Padding(
                          padding: EdgeInsets.all(32.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.notifications_off_outlined, size: 72.sp, color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4)),
                              SizedBox(height: 16.h),
                              Text(
                                'لا توجد إشعارات',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'ستظهر الإشعارات هنا عند ورودها',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        itemCount: notifications.length,
                        itemBuilder: (_, index) {
                          final notification = notifications.reversed.toList()[index];
                          return _NotificationTile(
                            notification: notification,
                            colorScheme: colorScheme,
                            onTap: () => _onNotificationTap(notification),
                            onDismiss: () {
                              ref.read(notificationProvider.notifier).markAsRead(notification.id);
                            },
                          );
                        },
                      ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final NotificationEntity notification;
  final ColorScheme colorScheme;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  const _NotificationTile({
    required this.notification,
    required this.colorScheme,
    required this.onTap,
    required this.onDismiss,
  });

  IconData _icon() {
    switch (notification.type) {
      case 'new_order':
        return Icons.inventory_2_outlined;
      case 'delivery_accepted':
        return Icons.check_circle_outline;
      case 'delivery_completed':
        return Icons.check_circle;
      case 'subscription_approved':
        return Icons.verified;
      case 'subscription_rejected':
        return Icons.cancel_outlined;
      case 'account_frozen':
        return Icons.ac_unit_outlined;
      case 'complaint_update':
        return Icons.assignment_outlined;
      case 'registration_approved':
        return Icons.thumb_up_outlined;
      case 'registration_rejected':
        return Icons.thumb_down_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _iconColor() {
    switch (notification.type) {
      case 'new_order':
        return colorScheme.primary;
      case 'delivery_accepted':
        return Colors.orange;
      case 'delivery_completed':
        return Colors.green;
      case 'subscription_approved':
        return Colors.green;
      case 'subscription_rejected':
        return colorScheme.error;
      case 'account_frozen':
        return Colors.lightBlue;
      case 'complaint_update':
        return colorScheme.primary;
      case 'registration_approved':
        return Colors.green;
      case 'registration_rejected':
        return colorScheme.error;
      default:
        return colorScheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = notification.isRead != true;

    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20.w),
        color: colorScheme.primaryContainer,
        child: Icon(Icons.check, color: colorScheme.onPrimaryContainer),
      ),
      onDismissed: (_) => onDismiss(),
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          color: isUnread ? colorScheme.primaryContainer.withValues(alpha: 0.15) : Colors.transparent,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: _iconColor().withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(_icon(), size: 22.sp, color: _iconColor()),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              notification.title ?? '',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                          if (isUnread)
                            Container(
                              width: 8.r,
                              height: 8.r,
                              margin: EdgeInsets.only(top: 4.h, right: 4.w),
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      if (notification.body != null && notification.body!.isNotEmpty) ...[
                        SizedBox(height: 4.h),
                        Text(
                          notification.body!,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      SizedBox(height: 4.h),
                      Text(
                        notification.createdAt != null ? Helpers.timeAgo(notification.createdAt!) : '',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
