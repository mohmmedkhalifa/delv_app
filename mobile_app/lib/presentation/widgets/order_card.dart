import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/order.dart';
import '../../core/utils/helpers.dart';
import 'status_badge.dart';

class OrderCard extends StatelessWidget {
  final Order order;
  final VoidCallback? onTap;

  const OrderCard({super.key, required this.order, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '#${order.id.length > 8 ? order.id.substring(0, 8) : order.id}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  StatusBadge(status: order.status),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.trip_origin,
                      size: 16.sp, color: theme.colorScheme.primary),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      order.pickupAddress ?? '---',
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Icon(Icons.location_on,
                      size: 16.sp, color: theme.colorScheme.error),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      order.deliveryAddress ?? '---',
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  if (order.totalPrice != null) ...[
                    Icon(Icons.payments,
                        size: 16.sp, color: theme.colorScheme.secondary),
                    SizedBox(width: 4.w),
                    Text(
                      Helpers.formatCurrency(order.totalPrice!),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.secondary,
                      ),
                    ),
                    SizedBox(width: 16.w),
                  ],
                  if (order.createdAt != null) ...[
                    Icon(Icons.access_time,
                        size: 14.sp, color: theme.colorScheme.onSurfaceVariant),
                    SizedBox(width: 4.w),
                    Text(
                      Helpers.timeAgo(order.createdAt!),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
              if (order.captainId != null && order.captainId!.isNotEmpty) ...[
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Icon(Icons.person,
                        size: 16.sp, color: theme.colorScheme.onSurfaceVariant),
                    SizedBox(width: 4.w),
                    Text(
                      'الكابتن: ${order.captainId}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
