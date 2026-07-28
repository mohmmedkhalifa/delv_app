import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/order_provider.dart';
import '../../../core/utils/helpers.dart';

class DeliveryHistoryScreen extends ConsumerStatefulWidget {
  const DeliveryHistoryScreen({super.key});

  @override
  ConsumerState<DeliveryHistoryScreen> createState() => _DeliveryHistoryScreenState();
}

class _DeliveryHistoryScreenState extends ConsumerState<DeliveryHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(orderProvider.notifier).getOrders();
    });
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final orderState = ref.read(orderProvider);
      if (!orderState.isLoading) {
        ref.read(orderProvider.notifier).getOrders();
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final orderState = ref.watch(orderProvider);

    final allOrders = orderState.history;
    final completed = allOrders
        .where((o) => o.status == 'delivered' || o.status == 'completed')
        .toList();
    final cancelled = allOrders
        .where((o) => o.status == 'cancelled')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'سجل التوصيل',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600),
          unselectedLabelStyle: TextStyle(fontSize: 13.sp),
          tabs: [
            Tab(text: 'الكل (${allOrders.length})'),
            Tab(text: 'المكتملة (${completed.length})'),
            Tab(text: 'الملغية (${cancelled.length})'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList(colorScheme, allOrders, orderState.isLoading),
          _buildOrderList(colorScheme, completed, orderState.isLoading),
          _buildOrderList(colorScheme, cancelled, orderState.isLoading),
        ],
      ),
    );
  }

  Widget _buildOrderList(ColorScheme colorScheme, List<dynamic> orders, bool isLoading) {
    if (isLoading && orders.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: 64.r,
              color: colorScheme.onSurfaceVariant,
            ),
            SizedBox(height: 16.h),
            Text(
              'لا توجد طلبات',
              style: TextStyle(
                fontSize: 16.sp,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(16.w),
      itemCount: orders.length + (isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == orders.length) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        return _buildOrderCard(colorScheme, orders[index]);
      },
    );
  }

  Widget _buildOrderCard(ColorScheme colorScheme, dynamic order) {
    final isCompleted = order.status == 'delivered' || order.status == 'completed';
    final statusLabel = isCompleted ? 'مكتمل' : 'ملغي';
    final statusColor = isCompleted ? Colors.green : colorScheme.error;
    final rating = order.rating;
    final earnings = order.deliveryFee ?? 0.0;
    final createdDate = order.createdAt;

    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/captain/order-management',
            arguments: order.id,
          );
        },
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
                      color: statusColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (createdDate != null)
                    Text(
                      Helpers.formatDate(createdDate),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(Icons.person, size: 16.r, color: colorScheme.onSurfaceVariant),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'العميل: ${order.customerId ?? ''}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16.r, color: colorScheme.error),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      order.pickupAddress ?? '',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Icon(Icons.flag, size: 16.r, color: Colors.green),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      order.deliveryAddress ?? '',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: colorScheme.onSurfaceVariant,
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
                  if (rating != null) ...[
                    Icon(Icons.star, size: 16.r, color: Colors.amber),
                    SizedBox(width: 4.w),
                    Text(
                      '$rating',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.amber,
                      ),
                    ),
                    SizedBox(width: 16.w),
                  ],
                  Icon(Icons.payments, size: 16.r, color: colorScheme.secondary),
                  SizedBox(width: 4.w),
                  Text(
                    '+${earnings.toStringAsFixed(0)} شيكل',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.secondary,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.chevron_left,
                    size: 20.r,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
