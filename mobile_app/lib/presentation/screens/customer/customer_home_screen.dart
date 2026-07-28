import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/entities/user.dart';
import '../../../core/utils/extensions.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/order_card.dart';
import '../../widgets/customer_bottom_nav.dart';

final _homeUserProvider = FutureProvider.autoDispose<User?>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final res = await api.get('/user/profile');
    final d = res.data;
    final b = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
    return User.fromJson(b as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});

final _homeOrdersProvider = FutureProvider.autoDispose<List<Order>>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final res = await api.get('/user/orders', queryParameters: {'page': 1});
    final d = res.data;
    final b = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
    final list = (b['orders'] as List<dynamic>? ?? []);
    return list.map((e) => Order.fromJson(e as Map<String, dynamic>)).toList();
  } catch (_) {
    return [];
  }
});

final _homeUnreadProvider = FutureProvider.autoDispose<int>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final res = await api.get('/notifications/unread/count');
    final d = res.data;
    if (d is Map<String, dynamic>) return d['count'] as int? ?? 0;
    return 0;
  } catch (_) {
    return 0;
  }
});

class CustomerHomeScreen extends ConsumerWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final userAsync = ref.watch(_homeUserProvider);
    final ordersAsync = ref.watch(_homeOrdersProvider);
    final unreadAsync = ref.watch(_homeUnreadProvider);
    final userName = userAsync.valueOrNull?.fullName ?? 'مستخدم';
    final unread = unreadAsync.valueOrNull ?? 0;

    final orders = ordersAsync.valueOrNull ?? [];
    final activeOrders = orders.where((o) =>
        o.status != 'delivered' && o.status != 'cancelled' && o.status != 'completed').toList();
    final history = orders.where((o) =>
        o.status == 'delivered' || o.status == 'cancelled' || o.status == 'completed').toList();

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(_homeOrdersProvider);
          ref.invalidate(_homeUnreadProvider);
          ref.invalidate(_homeUserProvider);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              floating: true,
              title: Text('مرحباً، $userName'),
              actions: [
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined),
                      onPressed: () => Navigator.of(context).pushNamed(AppRoutes.notifications),
                    ),
                    if (unread > 0)
                      Positioned(
                        left: 8.w,
                        top: 8.h,
                        child: Container(
                          padding: EdgeInsets.all(4.r),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error,
                            shape: BoxShape.circle,
                          ),
                          constraints: BoxConstraints(minWidth: 18.w, minHeight: 18.h),
                          child: Text(
                            '$unread',
                            style: TextStyle(
                              color: theme.colorScheme.onError,
                              fontSize: 10.sp,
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
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _QuickActionsGrid(),
                    SizedBox(height: 16.h),
                    if (ordersAsync.isLoading || userAsync.isLoading)
                      _ShimmerLoading()
                    else ...[
                      if (activeOrders.isNotEmpty) ...[
                        _ActiveOrderCard(order: activeOrders.first),
                        SizedBox(height: 16.h),
                      ],
                      Text('الطلبات السابقة', style: theme.textTheme.titleLarge),
                      SizedBox(height: 8.h),
                      if (history.isEmpty)
                        _EmptyOrders()
                      else
                        ...history.take(5).map((o) => OrderCard(
                          order: o,
                          onTap: () => Navigator.of(context).pushNamed(
                            AppRoutes.customerTrackOrder,
                            arguments: o.id,
                          ),
                        )),
                    ],
                    SizedBox(height: 80.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomerBottomNav(
        currentIndex: 0,
        onTap: (i) {
          switch (i) {
            case 0: break;
            case 1: Navigator.of(context).pushNamed(AppRoutes.customerOrderHistory);
            case 2: Navigator.of(context).pushNamed(AppRoutes.customerProfile);
          }
        },
      ),
    );
  }
}

class _QuickActionsGrid extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final actions = [
      ('طلب جديد', Icons.add_circle_outline, AppRoutes.customerCreateOrder),
      ('تتبع الطلب', Icons.navigation, AppRoutes.customerTrackOrder),
      ('الطلبات السابقة', Icons.history, AppRoutes.customerOrderHistory),
      ('الدعم', Icons.support_agent, AppRoutes.customerComplaints),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.4,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
      ),
      itemCount: actions.length,
      itemBuilder: (_, i) {
        final (label, icon, route) = actions[i];
        return Material(
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(16.r),
            onTap: () => Navigator.of(context).pushNamed(route),
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 28.sp, color: theme.colorScheme.primary),
                  SizedBox(height: 6.h),
                  Text(label, style: theme.textTheme.labelLarge, textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ActiveOrderCard extends ConsumerWidget {
  final Order order;
  const _ActiveOrderCard({required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(Icons.delivery_dining, color: theme.colorScheme.onPrimaryContainer),
        ),
        title: Text(
          'طلب نشط #${order.id.length > 6 ? order.id.substring(0, 6) : order.id}',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        subtitle: Row(
          children: [
            StatusBadge(status: order.status),
            SizedBox(width: 8.w),
            if (order.distance != null)
              Text(Helpers.formatDistance(order.distance! * 1000), style: theme.textTheme.bodySmall),
          ],
        ),
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AddressRow(icon: Icons.trip_origin, address: order.pickupAddress ?? '---', color: theme.colorScheme.primary),
                SizedBox(height: 6.h),
                _AddressRow(icon: Icons.location_on, address: order.deliveryAddress ?? '---', color: theme.colorScheme.error),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.customerTrackOrder, arguments: order.id),
                        icon: const Icon(Icons.navigation),
                        label: const Text('تتبع'),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.chat, arguments: order.id),
                        icon: const Icon(Icons.chat),
                        label: const Text('دردشة'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressRow extends StatelessWidget {
  final IconData icon;
  final String address;
  final Color color;
  const _AddressRow({required this.icon, required this.address, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: color),
        SizedBox(width: 8.w),
        Expanded(child: Text(address, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}

class _ShimmerLoading extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: List.generate(3, (i) => Padding(
          padding: EdgeInsets.symmetric(vertical: 6.h),
          child: Container(
            height: 100.h,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r)),
          ),
        )),
      ),
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h),
        child: Column(
          children: [
            Icon(Icons.inbox_outlined, size: 48.sp, color: theme.colorScheme.onSurfaceVariant),
            SizedBox(height: 8.h),
            Text('لا توجد طلبات سابقة', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
