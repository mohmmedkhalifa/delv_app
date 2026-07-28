import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/captain_provider.dart';
import '../../providers/location_provider.dart';
import '../../../core/utils/helpers.dart';

class IncomingOrdersScreen extends ConsumerStatefulWidget {
  const IncomingOrdersScreen({super.key});

  @override
  ConsumerState<IncomingOrdersScreen> createState() => _IncomingOrdersScreenState();
}

class _IncomingOrdersScreenState extends ConsumerState<IncomingOrdersScreen> {
  Timer? _autoRefreshTimer;
  String _sortBy = 'distance';
  bool _soundPlayed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(locationProvider.notifier).getCurrentLocation();
      _fetchOrders();
    });
    _autoRefreshTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      _fetchOrders();
      final state = ref.read(captainProvider);
      if (state.nearbyOrders.isNotEmpty && !_soundPlayed) {
        HapticFeedback.heavyImpact();
        _soundPlayed = true;
      } else if (state.nearbyOrders.isEmpty) {
        _soundPlayed = false;
      }
    });
  }

  void _fetchOrders() {
    ref.read(captainProvider.notifier).getNearbyOrders();
  }

  @override
  void dispose() {
    _autoRefreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final state = ref.watch(captainProvider);
    var orders = List<dynamic>.from(state.nearbyOrders);

    switch (_sortBy) {
      case 'distance':
        orders.sort((a, b) => (a.distance ?? 0.0).compareTo(b.distance ?? 0.0));
        break;
      case 'price':
        orders.sort((a, b) => (b.deliveryFee ?? 0.0).compareTo(a.deliveryFee ?? 0.0));
        break;
      case 'time':
        orders.sort((a, b) {
          final aTime = a.createdAt ?? DateTime.now();
          final bTime = b.createdAt ?? DateTime.now();
          return aTime.compareTo(bTime);
        });
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الطلبات الواردة',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.sort, color: colorScheme.onSurface),
            onSelected: (value) => setState(() => _sortBy = value),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'distance',
                child: Row(
                  children: [
                    Icon(Icons.near_me, size: 18.r, color: _sortBy == 'distance' ? colorScheme.primary : null),
                    SizedBox(width: 8.w),
                    Text('الأقرب', style: TextStyle(fontSize: 13.sp)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'price',
                child: Row(
                  children: [
                    Icon(Icons.payments, size: 18.r, color: _sortBy == 'price' ? colorScheme.primary : null),
                    SizedBox(width: 8.w),
                    Text('الأعلى سعراً', style: TextStyle(fontSize: 13.sp)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'time',
                child: Row(
                  children: [
                    Icon(Icons.access_time, size: 18.r, color: _sortBy == 'time' ? colorScheme.primary : null),
                    SizedBox(width: 8.w),
                    Text('الأحدث', style: TextStyle(fontSize: 13.sp)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _fetchOrders();
        },
        child: state.isLoading && orders.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : orders.isEmpty
                ? ListView(
                    children: [
                      SizedBox(height: 120.h),
                      Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.sentiment_neutral,
                              size: 64.r,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'لا توجد طلبات متاحة حالياً',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'سيتم تحديث القائمة تلقائياً',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: orders.length,
                    itemBuilder: (context, index) => _buildOrderCard(
                      colorScheme, orders[index], state.isLoading,
                    ),
                  ),
      ),
    );
  }

  Widget _buildOrderCard(ColorScheme colorScheme, dynamic order, bool isLoading) {
    final timeSinceOrder = order.createdAt != null
        ? Helpers.timeAgo(order.createdAt as DateTime)
        : '';
    final distanceText = order.distance != null
        ? Helpers.formatDistance((order.distance as num).toDouble() * 1000)
        : '-- كم';

    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.near_me, size: 16.r, color: colorScheme.primary),
                SizedBox(width: 4.w),
                Text(
                  distanceText,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.primary,
                  ),
                ),
                SizedBox(width: 16.w),
                Icon(Icons.access_time, size: 16.r, color: colorScheme.onSurfaceVariant),
                SizedBox(width: 4.w),
                Text(
                  timeSinceOrder,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    '${order.deliveryFee?.toStringAsFixed(0) ?? '0'} شيكل',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.location_on, size: 16.r, color: colorScheme.error),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'من: ${order.pickupAddress ?? 'عنوان الاستلام'}',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'إلى: ${order.deliveryAddress ?? 'عنوان التوصيل'}',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (order.itemDescription != null && order.itemDescription!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.inventory_2, size: 16.r, color: colorScheme.onSurfaceVariant),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      order.itemDescription!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Icons.person, size: 16.r, color: colorScheme.onSurfaceVariant),
                SizedBox(width: 8.w),
                Text(
                  'العميل: ${order.customerId ?? ''}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44.h,
                    child: FilledButton.icon(
                      onPressed: isLoading ? null : () => _acceptOrder(order.id),
                      icon: Icon(Icons.check, size: 18.r),
                      label: Text(
                        'قبول',
                        style: TextStyle(fontSize: 14.sp),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: SizedBox(
                    height: 44.h,
                    child: OutlinedButton.icon(
                      onPressed: isLoading ? null : () => _rejectOrder(order.id),
                      icon: Icon(Icons.close, size: 18.r),
                      label: Text(
                        'رفض',
                        style: TextStyle(fontSize: 14.sp),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colorScheme.error,
                        side: BorderSide(color: colorScheme.error),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _acceptOrder(String orderId) async {
    final navigator = Navigator.of(context);
    await ref.read(captainProvider.notifier).acceptOrder(orderId);
    if (mounted) {
      navigator.pushNamed('/captain/order-management', arguments: orderId);
    }
  }

  void _rejectOrder(String orderId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'رفض الطلب',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'هل أنت متأكد من رفض هذا الطلب؟',
          style: TextStyle(fontSize: 14.sp),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('تراجع', style: TextStyle(fontSize: 14.sp)),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
            },
            child: Text('تأكيد الرفض', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }
}
