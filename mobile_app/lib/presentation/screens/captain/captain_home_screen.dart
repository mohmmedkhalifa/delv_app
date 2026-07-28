import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/captain_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/subscription_provider.dart';
import '../../shared/widgets/bottom_nav_bar.dart';
import '../../../domain/entities/order.dart';

class CaptainHomeScreen extends ConsumerStatefulWidget {
  const CaptainHomeScreen({super.key});

  @override
  ConsumerState<CaptainHomeScreen> createState() => _CaptainHomeScreenState();
}

class _CaptainHomeScreenState extends ConsumerState<CaptainHomeScreen> {
  int _currentIndex = 0;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(captainProvider.notifier).getProfile();
      ref.read(captainProvider.notifier).getStats();
      ref.read(captainProvider.notifier).getOrders();
      ref.read(orderProvider.notifier).getOrders();
      ref.read(notificationProvider.notifier).getUnreadCount();
      ref.read(subscriptionProvider.notifier).getStatus();
    });
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      ref.read(captainProvider.notifier).getOrders();
      ref.read(notificationProvider.notifier).getUnreadCount();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final captainState = ref.watch(captainProvider);
    final orderState = ref.watch(orderProvider);
    final notificationState = ref.watch(notificationProvider);
    final subscriptionState = ref.watch(subscriptionProvider);
    final captain = captainState.profile;

    final activeOrders = orderState.currentOrders
        .where((o) => o.status == 'accepted' || o.status == 'on_the_way_to_pickup' || o.status == 'picked_up' || o.status == 'in_delivery')
        .toList();
    final currentOrder = activeOrders.isNotEmpty ? activeOrders.first : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مرحباً، ${captain?.fullName ?? ''}',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              if (notificationState.unreadCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: BoxDecoration(
                      color: colorScheme.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(
                      minWidth: 18.r,
                      minHeight: 18.r,
                    ),
                    child: Text(
                      '${notificationState.unreadCount}',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: colorScheme.onError,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(captainProvider.notifier).getProfile();
          await ref.read(captainProvider.notifier).getStats();
          await ref.read(captainProvider.notifier).getOrders();
          await ref.read(subscriptionProvider.notifier).getStatus();
        },
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            _buildAvailabilityToggle(colorScheme, captainState),
            SizedBox(height: 16.h),
            _buildSubscriptionBanner(colorScheme, subscriptionState, captain),
            SizedBox(height: 16.h),
            _buildQuickStats(colorScheme, captainState, captain),
            SizedBox(height: 16.h),
            if (currentOrder != null)
              _buildActiveOrderCard(colorScheme, currentOrder),
            if (currentOrder != null) SizedBox(height: 16.h),
            _buildNewOrdersSection(colorScheme, orderState),
          ],
        ),
      ),
      bottomNavigationBar: CaptainBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          _handleNavigation(index);
        },
      ),
    );
  }

  Widget _buildAvailabilityToggle(ColorScheme colorScheme, CaptainState state) {
    final isAvailable = state.isAvailable;
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  isAvailable ? Icons.check_circle : Icons.cancel,
                  color: isAvailable ? Colors.green : Colors.red,
                  size: 28.r,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isAvailable ? 'متاح' : 'غير متاح',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: isAvailable ? Colors.green : Colors.red,
                        ),
                      ),
                      Text(
                        isAvailable ? 'يمكنك استقبال الطلبات' : 'لا تستقبل الطلبات حالياً',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: isAvailable,
                  activeColor: Colors.green,
                  onChanged: (_) {
                    ref.read(captainProvider.notifier).toggleAvailability();
                  },
                ),
              ],
            ),
            if (state.isLoading)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: LinearProgressIndicator(
                  minHeight: 2.h,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionBanner(ColorScheme colorScheme, SubscriptionState state, dynamic captain) {
    final subscription = state.status;
    final isSubscribed = captain?.isSubscribed ?? false;
    final expiresAt = captain?.subscriptionExpiresAt;

    if (!isSubscribed || (expiresAt != null && expiresAt.isBefore(DateTime.now()))) {
      return Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: colorScheme.onErrorContainer, size: 24.r),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'اشتراكك غير نشط',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'يرجى تجديد الاشتراك لاستقبال الطلبات',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/captain/subscription');
              },
              child: Text(
                'تجديد الاشتراك',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (subscription?.status == 'pending') {
      return Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.orange.shade100,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(Icons.hourglass_empty, color: Colors.orange.shade800, size: 24.r),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                'اشتراكك قيد المراجعة',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.orange.shade800,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (expiresAt != null) {
      final daysLeft = expiresAt.difference(DateTime.now()).inDays;
      return Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(Icons.verified, color: Colors.green, size: 20.r),
            SizedBox(width: 8.w),
            Text(
              'اشتراكك نشط - ${daysLeft >= 0 ? "متبقي $daysLeft يوم" : "منتهي"}',
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.green.shade800,
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildQuickStats(ColorScheme colorScheme, CaptainState state, dynamic captain) {
    final stats = state.stats;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'إحصائيات سريعة',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                colorScheme,
                icon: Icons.receipt_long,
                label: 'إجمالي الطلبات',
                value: '${captain?.totalOrders ?? stats?['totalOrders'] ?? 0}',
                color: colorScheme.primary,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildStatCard(
                colorScheme,
                icon: Icons.check_circle,
                label: 'الطلبات المكتملة',
                value: '${captain?.completedOrders ?? stats?['completedOrders'] ?? 0}',
                color: Colors.green,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                colorScheme,
                icon: Icons.star,
                label: 'التقييم',
                value: '${(captain?.averageRating ?? stats?['averageRating'] ?? 0.0).toStringAsFixed(1)}',
                color: Colors.amber,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildStatCard(
                colorScheme,
                icon: Icons.payments,
                label: 'الأرباح',
                value: '${stats?['totalEarnings'] ?? 0} شيكل',
                color: colorScheme.secondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(ColorScheme colorScheme, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24.r),
            SizedBox(height: 8.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveOrderCard(ColorScheme colorScheme, dynamic order) {
    final statusLabels = {
      'accepted': 'تم القبول',
      'on_the_way_to_pickup': 'في الطريق للاستلام',
      'picked_up': 'تم الاستلام',
      'in_delivery': 'قيد التوصيل',
    };

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'طلب نشط',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  statusLabels[order.status] ?? order.status ?? '',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Icons.location_on, size: 16.r, color: colorScheme.error),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    order.pickupAddress ?? 'عنوان الاستلام',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.flag, size: 16.r, color: Colors.green),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    order.deliveryAddress ?? 'عنوان التوصيل',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Icons.person, size: 16.r, color: colorScheme.onSurfaceVariant),
                SizedBox(width: 8.w),
                Text(
                  'العميل: ${order.customerId ?? ''}',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                FilledButton.tonal(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/captain/order-management',
                      arguments: order.id,
                    );
                  },
                  child: Text(
                    'عرض التفاصيل',
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewOrdersSection(ColorScheme colorScheme, OrderState state) {
    final pendingOrders = state.currentOrders
        .where((o) => o.status == 'pending' || o.status == 'searching')
        .toList();

    if (pendingOrders.isEmpty) {
      return Card(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 48.r,
                  color: colorScheme.onSurfaceVariant,
                ),
                SizedBox(height: 12.h),
                Text(
                  'لا توجد طلبات جديدة',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'طلبات جديدة',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: colorScheme.error,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                '${pendingOrders.length}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: colorScheme.onError,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/captain/incoming-orders');
              },
              child: Text(
                'عرض الكل',
                style: TextStyle(fontSize: 13.sp),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ...pendingOrders.take(3).map((order) => _buildOrderListItem(colorScheme, order)),
      ],
    );
  }

  Widget _buildOrderListItem(ColorScheme colorScheme, dynamic order) {
    return Card(
      margin: EdgeInsets.only(bottom: 8.h),
      child: ListTile(
        leading: Icon(Icons.delivery_dining, color: colorScheme.primary),
        title: Text(
          order.pickupAddress ?? '',
          style: TextStyle(fontSize: 13.sp),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${order.deliveryFee?.toStringAsFixed(0) ?? '0'} شيكل',
          style: TextStyle(fontSize: 12.sp, color: colorScheme.secondary),
        ),
        trailing: Icon(Icons.chevron_left, color: colorScheme.onSurfaceVariant),
        onTap: () {
          Navigator.pushNamed(context, '/captain/incoming-orders');
        },
      ),
    );
  }

  void _handleNavigation(int index) {
    switch (index) {
      case 1:
        Navigator.pushNamed(context, '/captain/incoming-orders');
        break;
      case 2:
        Navigator.pushNamed(context, '/captain/earnings');
        break;
      case 3:
        Navigator.pushNamed(context, '/notifications');
        break;
      case 4:
        Navigator.pushNamed(context, '/captain/profile');
        break;
    }
  }
}
