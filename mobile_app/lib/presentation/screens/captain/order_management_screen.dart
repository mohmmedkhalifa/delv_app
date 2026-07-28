import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/order_provider.dart';
import '../../providers/captain_provider.dart';
import '../../../core/utils/helpers.dart';

class OrderManagementScreen extends ConsumerStatefulWidget {
  final String orderId;

  const OrderManagementScreen({super.key, required this.orderId});

  @override
  ConsumerState<OrderManagementScreen> createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends ConsumerState<OrderManagementScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(orderProvider.notifier).getOrderById(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final orderState = ref.watch(orderProvider);
    final order = orderState.selectedOrder;

    final statusFlow = _getStatusFlow(order?.status);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إدارة الطلب',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: orderState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : order == null
              ? Center(
                  child: Text(
                    'الطلب غير موجود',
                    style: TextStyle(fontSize: 16.sp, color: colorScheme.onSurfaceVariant),
                  ),
                )
              : ListView(
                  padding: EdgeInsets.all(16.w),
                  children: [
                    _buildStatusHeader(colorScheme, order),
                    SizedBox(height: 16.h),
                    if (statusFlow != null) ...[
                      _buildStatusFlowCard(colorScheme, order, statusFlow, orderState.isLoading),
                      SizedBox(height: 16.h),
                    ],
                    _buildMapPlaceholder(colorScheme),
                    SizedBox(height: 16.h),
                    _buildOrderDetails(colorScheme, order),
                    SizedBox(height: 16.h),
                    _buildQuickActions(colorScheme, order),
                    SizedBox(height: 16.h),
                    if (order.status == 'in_delivery')
                      _buildCompleteDeliveryButton(colorScheme, order),
                    if (order.status != 'delivered' &&
                        order.status != 'completed' &&
                        order.status != 'cancelled')
                      _buildCancelButton(colorScheme, order),
                  ],
                ),
    );
  }

  String? _getStatusFlow(String? status) {
    switch (status) {
      case 'accepted':
        return 'on_the_way_to_pickup';
      case 'on_the_way_to_pickup':
        return 'picked_up';
      case 'picked_up':
        return 'in_delivery';
      case 'in_delivery':
        return 'delivered';
      default:
        return null;
    }
  }

  Widget _buildStatusHeader(ColorScheme colorScheme, dynamic order) {
    final statusLabels = {
      'accepted': 'تم القبول',
      'on_the_way_to_pickup': 'في الطريق للاستلام',
      'picked_up': 'تم الاستلام',
      'in_delivery': 'قيد التوصيل',
      'delivered': 'تم التوصيل',
      'completed': 'مكتمل',
      'cancelled': 'ملغي',
    };

    final statusColors = {
      'accepted': Colors.blue,
      'on_the_way_to_pickup': Colors.orange,
      'picked_up': Colors.teal,
      'in_delivery': Colors.purple,
      'delivered': Colors.green,
      'completed': Colors.green,
      'cancelled': Colors.red,
    };

    final color = statusColors[order.status] ?? colorScheme.primary;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.info_outline,
                color: color,
                size: 28.r,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'حالة الطلب',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    statusLabels[order.status] ?? order.status ?? '',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
            _buildStatusBadge(colorScheme, order.status),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(ColorScheme colorScheme, String? status) {
    final isActive = status == 'accepted' ||
        status == 'on_the_way_to_pickup' ||
        status == 'picked_up' ||
        status == 'in_delivery';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.shade50 : colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isActive ? Icons.pending_actions : Icons.cancel,
            size: 16.r,
            color: isActive ? Colors.green : colorScheme.onErrorContainer,
          ),
          SizedBox(width: 4.w),
          Text(
            isActive ? 'جاري' : 'منتهي',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.green : colorScheme.onErrorContainer,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusFlowCard(ColorScheme colorScheme, dynamic order, String nextStatus, bool isLoading) {
    final statusActions = {
      'on_the_way_to_pickup': {
        'label': 'في الطريق للاستلام',
        'icon': Icons.directions_car,
      },
      'picked_up': {
        'label': 'تم الاستلام',
        'icon': Icons.inventory,
      },
      'in_delivery': {
        'label': 'قيد التوصيل',
        'icon': Icons.local_shipping,
      },
      'delivered': {
        'label': 'تم التوصيل',
        'icon': Icons.check_circle,
      },
    };

    final action = statusActions[nextStatus]!;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الإجراء التالي',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: FilledButton.icon(
                onPressed: isLoading
                    ? null
                    : () => _updateOrderStatus(nextStatus),
                icon: Icon(action['icon'] as IconData, size: 20.r),
                label: Text(
                  action['label'] as String,
                  style: TextStyle(fontSize: 15.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateOrderStatus(String status) async {
    if (status == 'delivered') {
      _showRatingDialog();
      return;
    }
    await ref.read(captainProvider.notifier).updateOrderStatus(
      widget.orderId,
      status,
    );
    await ref.read(orderProvider.notifier).getOrderById(widget.orderId);
  }

  void _showRatingDialog() {
    int rating = 5;
    String? review;
    final controller = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            'تقييم العميل',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'قم بتقييم تجربة التوصيل مع هذا العميل',
                style: TextStyle(fontSize: 14.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  return IconButton(
                    icon: Icon(
                      i < rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 36.r,
                    ),
                    onPressed: () => setDialogState(() => rating = i + 1),
                  );
                }),
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'إضافة تعليق (اختياري)',
                  hintStyle: TextStyle(fontSize: 13.sp),
                ),
                maxLines: 3,
                onChanged: (v) => review = v,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('تخطي', style: TextStyle(fontSize: 14.sp)),
            ),
            FilledButton(
              onPressed: () async {
                Navigator.pop(ctx);
                await ref.read(captainProvider.notifier).updateOrderStatus(
                  widget.orderId,
                  'delivered',
                  data: {'rating': rating, 'review': review ?? ''},
                );
                await ref.read(orderProvider.notifier).getOrderById(widget.orderId);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم إكمال التوصيل بنجاح', style: TextStyle(fontSize: 14.sp)),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              child: Text('تأكيد', style: TextStyle(fontSize: 14.sp)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapPlaceholder(ColorScheme colorScheme) {
    return Card(
      child: Container(
        height: 200.h,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.map_outlined,
                size: 48.r,
                color: colorScheme.onSurfaceVariant,
              ),
              SizedBox(height: 8.h),
              Text(
                'خريطة الطريق',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                'من موقع الاستلام إلى التوصيل',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderDetails(ColorScheme colorScheme, dynamic order) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تفاصيل الطلب',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 16.h),
            _buildDetailRow(
              colorScheme,
              Icons.person,
              'العميل',
              'رقم العميل: ${order.customerId ?? ''}',
            ),
            SizedBox(height: 8.h),
            InkWell(
              onTap: () {},
              child: _buildDetailRow(
                colorScheme,
                Icons.phone,
                'رقم الهاتف',
                'اضغط للاتصال',
                iconColor: Colors.green,
              ),
            ),
            SizedBox(height: 8.h),
            _buildDetailRow(
              colorScheme,
              Icons.location_on,
              'عنوان الاستلام',
              order.pickupAddress ?? 'لا يوجد',
              iconColor: colorScheme.error,
            ),
            SizedBox(height: 8.h),
            _buildDetailRow(
              colorScheme,
              Icons.flag,
              'عنوان التوصيل',
              order.deliveryAddress ?? 'لا يوجد',
              iconColor: Colors.green,
            ),
            if (order.itemDescription != null && order.itemDescription!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              _buildDetailRow(
                colorScheme,
                Icons.inventory_2,
                'المواد',
                order.itemDescription!,
              ),
            ],
            if (order.pickupInstructions != null && order.pickupInstructions!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              _buildDetailRow(
                colorScheme,
                Icons.info_outline,
                'تعليمات الاستلام',
                order.pickupInstructions!,
              ),
            ],
            if (order.deliveryInstructions != null && order.deliveryInstructions!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              _buildDetailRow(
                colorScheme,
                Icons.info_outline,
                'تعليمات التوصيل',
                order.deliveryInstructions!,
              ),
            ],
            if (order.deliveryFee != null) ...[
              SizedBox(height: 8.h),
              Divider(color: colorScheme.outlineVariant),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.payments, size: 16.r, color: colorScheme.secondary),
                  SizedBox(width: 8.w),
                  Text(
                    'قيمة التوصيل',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${order.deliveryFee!.toStringAsFixed(0)} شيكل',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    ColorScheme colorScheme,
    IconData icon,
    String label,
    String value, {
    Color? iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18.r, color: iconColor ?? colorScheme.onSurfaceVariant),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(ColorScheme colorScheme, dynamic order) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إجراءات سريعة',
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
                  child: _buildActionButton(
                    colorScheme,
                    icon: Icons.phone,
                    label: 'اتصال بالعميل',
                    onTap: () {},
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildActionButton(
                    colorScheme,
                    icon: Icons.chat,
                    label: 'دردشة',
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/chat',
                        arguments: {'orderId': widget.orderId, 'customerId': order.customerId},
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    colorScheme,
                    icon: Icons.edit,
                    label: 'تعديل الطلب',
                    onTap: () => _showEditOrderDialog(order),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildActionButton(
                    colorScheme,
                    icon: Icons.share,
                    label: 'مشاركة',
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    ColorScheme colorScheme, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 12.h),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22.r, color: colorScheme.primary),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(fontSize: 11.sp),
          ),
        ],
      ),
    );
  }

  void _showEditOrderDialog(dynamic order) {
    final feeController = TextEditingController(
      text: order.deliveryFee?.toStringAsFixed(0) ?? '',
    );
    final notesController = TextEditingController(
      text: order.notes ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'تعديل الطلب',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: feeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'قيمة التوصيل',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'ملاحظات',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('إلغاء', style: TextStyle(fontSize: 14.sp)),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(captainProvider.notifier).updateOrderStatus(
                widget.orderId,
                order.status ?? 'accepted',
                data: {
                  'deliveryFee': double.tryParse(feeController.text) ?? order.deliveryFee,
                  'notes': notesController.text,
                },
              );
            },
            child: Text('حفظ', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }

  Widget _buildCompleteDeliveryButton(ColorScheme colorScheme, dynamic order) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: FilledButton.icon(
        onPressed: () => _updateOrderStatus('delivered'),
        icon: const Icon(Icons.check_circle),
        label: Text(
          'تم التوصيل',
          style: TextStyle(fontSize: 16.sp),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: Colors.green,
        ),
      ),
    );
  }

  Widget _buildCancelButton(ColorScheme colorScheme, dynamic order) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: SizedBox(
        width: double.infinity,
        height: 52.h,
        child: OutlinedButton.icon(
          onPressed: () => _showCancelDialog(),
          icon: const Icon(Icons.cancel_outlined),
          label: Text(
            'إلغاء الطلب',
            style: TextStyle(fontSize: 16.sp),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.error,
            side: BorderSide(color: colorScheme.error),
          ),
        ),
      ),
    );
  }

  void _showCancelDialog() {
    final reasons = [
      'العميل غير متوفر',
      'عنوان الاستلام غير صحيح',
      'ظرف طارئ',
      'المسافة بعيدة جداً',
      'أخرى',
    ];
    String? selectedReason;
    final otherController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            'إلغاء الطلب',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'يرجى اختيار سبب الإلغاء',
                style: TextStyle(fontSize: 14.sp),
              ),
              SizedBox(height: 16.h),
              ...reasons.map((reason) => RadioListTile<String>(
                title: Text(reason, style: TextStyle(fontSize: 13.sp)),
                value: reason,
                groupValue: selectedReason,
                onChanged: (v) => setDialogState(() => selectedReason = v),
                dense: true,
              )),
              if (selectedReason == 'أخرى')
                Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: TextField(
                    controller: otherController,
                    decoration: InputDecoration(
                      hintText: 'ذكر السبب',
                      hintStyle: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('تراجع', style: TextStyle(fontSize: 14.sp)),
            ),
            FilledButton(
              onPressed: () {
                if (selectedReason == null) return;
                Navigator.pop(ctx);
                final reason = selectedReason == 'أخرى'
                    ? otherController.text
                    : selectedReason!;
                ref.read(captainProvider.notifier).updateOrderStatus(
                  widget.orderId,
                  'cancelled',
                  data: {'cancelReason': reason},
                );
              },
              child: Text('تأكيد الإلغاء', style: TextStyle(fontSize: 14.sp)),
            ),
          ],
        ),
      ),
    );
  }
}
