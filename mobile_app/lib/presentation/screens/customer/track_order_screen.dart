import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/entities/captain.dart';

final _trackOrderProvider = FutureProvider.autoDispose.family<Order?, String>((ref, orderId) async {
  final api = ref.watch(apiClientProvider);
  try {
    final res = await api.get('/orders/$orderId');
    final d = res.data;
    final b = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
    return Order.fromJson(b as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});

final _trackCaptainProvider = FutureProvider.autoDispose.family<Captain?, String?>((ref, captainId) async {
  if (captainId == null) return null;
  final api = ref.watch(apiClientProvider);
  try {
    final res = await api.get('/captains/$captainId');
    final d = res.data;
    final b = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
    return Captain.fromJson(b as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});

class TrackOrderScreen extends ConsumerStatefulWidget {
  final String orderId;

  const TrackOrderScreen({super.key, required this.orderId});

  @override
  ConsumerState<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends ConsumerState<TrackOrderScreen> {
  Timer? _pollingTimer;
  final _mapController = MapController();
  bool _showCancelDialog = false;
  final _cancelReasonController = TextEditingController();
  int _rating = 0;
  bool _showRating = false;
  bool _isCancelling = false;
  bool _isRating = false;

  @override
  void initState() {
    super.initState();
    _startPolling();
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    _cancelReasonController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  void _startPolling() {
    _pollingTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      ref.invalidate(_trackOrderProvider(widget.orderId));
    });
  }

  Future<void> _cancelOrder() async {
    if (_cancelReasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال سبب الإلغاء')),
      );
      return;
    }
    setState(() => _isCancelling = true);
    try {
      final api = ref.read(apiClientProvider);
      await api.put('/orders/${widget.orderId}/cancel', data: {
        'reason': _cancelReasonController.text,
      });
      ref.invalidate(_trackOrderProvider(widget.orderId));
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم إلغاء الطلب')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل الإلغاء: $e'), backgroundColor: Theme.of(context).colorScheme.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isCancelling = false);
    }
  }

  Future<void> _submitRating() async {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى اختيار تقييم')),
      );
      return;
    }
    setState(() => _isRating = true);
    try {
      final api = ref.read(apiClientProvider);
      await api.put('/orders/${widget.orderId}/rate', data: {'rating': _rating});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('شكراً على تقييمك')),
        );
        setState(() => _showRating = false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل في إرسال التقييم: $e'), backgroundColor: Theme.of(context).colorScheme.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isRating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final orderAsync = ref.watch(_trackOrderProvider(widget.orderId));
    final order = orderAsync.valueOrNull;
    final captainAsync = ref.watch(_trackCaptainProvider(order?.captainId));
    final captain = captainAsync.valueOrNull;

    final isDelivered = order?.status == 'delivered' || order?.status == 'completed';
    final isCancelled = order?.status == 'cancelled';

    return Scaffold(
      appBar: AppBar(
        title: Text('تتبع الطلب #${order?.id.substring(0, 6) ?? widget.orderId.substring(0, 6)}'),
        actions: [
          if (!isDelivered && !isCancelled)
            TextButton.icon(
              onPressed: () => setState(() => _showCancelDialog = true),
              icon: const Icon(Icons.cancel_outlined),
              label: const Text('إلغاء'),
              style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
            ),
        ],
      ),
      body: orderAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('خطأ: $e')),
        data: (order) {
          if (order == null) return const Center(child: Text('الطلب غير موجود'));

          return Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _mapCenter(order),
                  initialZoom: 14,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.delv.app',
                  ),
                  MarkerLayer(
                    markers: [
                      if (order.pickupLatitude != null && order.pickupLongitude != null)
                        Marker(
                          point: LatLng(order.pickupLatitude!, order.pickupLongitude!),
                          width: 40.w, height: 40.h,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.trip_origin, size: 32, color: Colors.green),
                              Text('الاستلام', style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                            ],
                          ),
                        ),
                      if (order.deliveryLatitude != null && order.deliveryLongitude != null)
                        Marker(
                          point: LatLng(order.deliveryLatitude!, order.deliveryLongitude!),
                          width: 40.w, height: 40.h,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.location_on, size: 32, color: Colors.red),
                              Text('التوصيل', style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                            ],
                          ),
                        ),
                      if (captain?.latitude != null && captain?.longitude != null && !isDelivered)
                        Marker(
                          point: LatLng(captain!.latitude!, captain.longitude!),
                          width: 40.w, height: 40.h,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.all(6.r),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                                child: const Icon(Icons.person, color: Colors.white, size: 18),
                              ),
                              Text('الكابتن', style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                            ],
                          ),
                        ),
                    ],
                  ),
                  PolylineLayer(
                    polylines: [
                      if (order.pickupLatitude != null && order.pickupLongitude != null &&
                          order.deliveryLatitude != null && order.deliveryLongitude != null)
                        Polyline(
                          points: [
                            if (captain?.latitude != null && captain?.longitude != null)
                              LatLng(captain!.latitude!, captain.longitude!),
                            LatLng(order.pickupLatitude!, order.pickupLongitude!),
                            LatLng(order.deliveryLatitude!, order.deliveryLongitude!),
                          ],
                          color: theme.colorScheme.primary.withValues(alpha: 0.6),
                          strokeWidth: 3,
                        ),
                    ],
                  ),
                ],
              ),
              DraggableScrollableSheet(
                initialChildSize: 0.35,
                minChildSize: 0.1,
                maxChildSize: 0.7,
                builder: (_, scrollController) => Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.shadow.withValues(alpha: 0.15),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: ListView(
                    controller: scrollController,
                    padding: EdgeInsets.all(16.w),
                    children: [
                      Center(
                        child: Container(
                          width: 40.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.outlineVariant,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      _buildStatusSection(theme, order),
                      SizedBox(height: 16.h),
                      _buildTimeline(theme, order),
                      SizedBox(height: 16.h),
                      _buildAddressSection(theme, order),
                      if (captain != null) ...[
                        SizedBox(height: 16.h),
                        _buildCaptainSection(theme, captain, order),
                      ],
                      SizedBox(height: 16.h),
                      _buildActionButtons(theme, order, isDelivered, isCancelled, captain),
                      if (isDelivered && !_showRating && order.rating == null) ...[
                        SizedBox(height: 12.h),
                        ElevatedButton.icon(
                          onPressed: () => setState(() => _showRating = true),
                          icon: const Icon(Icons.star),
                          label: const Text('تقييم الكابتن'),
                        ),
                      ],
                      if (_showRating) _buildRatingSection(theme),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
              if (_showCancelDialog) _buildCancelDialog(theme),
            ],
          );
        },
      ),
    );
  }

  LatLng _mapCenter(Order order) {
    if (order.pickupLatitude != null && order.pickupLongitude != null) {
      return LatLng(order.pickupLatitude!, order.pickupLongitude!);
    }
    if (order.deliveryLatitude != null && order.deliveryLongitude != null) {
      return LatLng(order.deliveryLatitude!, order.deliveryLongitude!);
    }
    return const LatLng(31.5, 34.75);
  }

  Widget _buildStatusSection(ThemeData theme, Order order) {
    final statusColors = <String, Color>{
      'pending': Colors.orange,
      'searching': Colors.orange,
      'accepted': Colors.blue,
      'picked_up': Colors.blue,
      'delivered': Colors.green,
      'completed': Colors.green,
      'cancelled': Colors.red,
    };
    final color = statusColors[order.status] ?? Colors.grey;

    return Row(
      children: [
        Container(
          width: 12.w, height: 12.h,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Helpers.translateOrderStatus(Helpers.orderStatusFromString(order.status)),
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, color: color),
              ),
              if (order.duration != null)
                Text(
                  'الوقت المتبقي: ${order.duration} دقيقة',
                  style: theme.textTheme.bodySmall,
                ),
            ],
          ),
        ),
        if (order.totalPrice != null)
          Text(
            Helpers.formatCurrency(order.totalPrice!),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.secondary,
            ),
          ),
      ],
    );
  }

  Widget _buildTimeline(ThemeData theme, Order order) {
    final steps = [
      ('قيد الانتظار', Icons.pending, order.status == 'pending' || order.status == 'searching' || order.status == 'accepted' || order.status == 'picked_up' || order.status == 'delivered' || order.status == 'completed'),
      ('تم القبول', Icons.check_circle, order.status == 'accepted' || order.status == 'picked_up' || order.status == 'delivered' || order.status == 'completed'),
      ('تم الاستلام', Icons.inventory, order.status == 'picked_up' || order.status == 'delivered' || order.status == 'completed'),
      ('تم التوصيل', Icons.location_on, order.status == 'delivered' || order.status == 'completed'),
    ];

    if (order.status == 'cancelled') {
      return Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            const Icon(Icons.cancel, color: Colors.red),
            SizedBox(width: 8.w),
            Expanded(child: Text('تم إلغاء الطلب', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600, fontFamily: 'Cairo'))),
          ],
        ),
      );
    }

    return Column(
      children: List.generate(steps.length, (i) {
        final (label, icon, isActive) = steps[i];
        final isLast = i == steps.length - 1;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 28.w, height: 28.h,
                  decoration: BoxDecoration(
                    color: isActive ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 14.sp, color: isActive ? theme.colorScheme.onPrimary : theme.colorScheme.onSurfaceVariant),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 32.h,
                    color: isActive ? theme.colorScheme.primary : theme.colorScheme.outlineVariant,
                  ),
              ],
            ),
            SizedBox(width: 12.w),
            Padding(
              padding: EdgeInsets.only(top: 4.h, bottom: isLast ? 0 : 16.h),
              child: Text(label, style: TextStyle(
                fontSize: 13.sp,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive ? theme.colorScheme.onSurface : theme.colorScheme.onSurfaceVariant,
                fontFamily: 'Cairo',
              )),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildAddressSection(ThemeData theme, Order order) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.trip_origin, size: 18.sp, color: Colors.green),
                SizedBox(width: 8.w),
                Expanded(child: Text(order.pickupAddress ?? '---', style: theme.textTheme.bodyMedium)),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.location_on, size: 18.sp, color: Colors.red),
                SizedBox(width: 8.w),
                Expanded(child: Text(order.deliveryAddress ?? '---', style: theme.textTheme.bodyMedium)),
              ],
            ),
            if (order.distance != null) ...[
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.straighten, size: 18.sp, color: theme.colorScheme.onSurfaceVariant),
                  SizedBox(width: 8.w),
                  Text('المسافة المتبقية: ${Helpers.formatDistance(order.distance! * 1000)}', style: theme.textTheme.bodySmall),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCaptainSection(ThemeData theme, Captain captain, Order order) {
    IconData vehicleIcon(String? type) {
      switch (type) {
        case 'motorcycle': return Icons.motorcycle;
        case 'car': return Icons.directions_car;
        case 'truck': return Icons.local_shipping;
        case 'bicycle': return Icons.pedal_bike;
        default: return Icons.directions_car;
      }
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28.r,
              backgroundColor: theme.colorScheme.primaryContainer,
              backgroundImage: captain.profileImage != null ? NetworkImage(captain.profileImage!) : null,
              child: captain.profileImage == null
                  ? Icon(Icons.person, size: 28.sp, color: theme.colorScheme.onPrimaryContainer)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(captain.fullName, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(vehicleIcon(captain.vehicleType), size: 14.sp, color: theme.colorScheme.onSurfaceVariant),
                      SizedBox(width: 4.w),
                      Text(captain.vehicleType ?? '---', style: theme.textTheme.bodySmall),
                      SizedBox(width: 12.w),
                      Icon(Icons.star, size: 14.sp, color: theme.colorScheme.secondary),
                      SizedBox(width: 4.w),
                      Text(captain.rating?.toStringAsFixed(1) ?? '---', style: theme.textTheme.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            if (captain.phone.isNotEmpty)
              IconButton(
                icon: Icon(Icons.phone, color: theme.colorScheme.primary),
                onPressed: () async {
                  final uri = Uri.parse('tel:${captain.phone}');
                  if (await canLaunchUrl(uri)) await launchUrl(uri);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(ThemeData theme, Order order, bool isDelivered, bool isCancelled, Captain? captain) {
    if (isCancelled) return const SizedBox.shrink();

    return Row(
      children: [
        if (captain != null) ...[
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () async {
                final uri = Uri.parse('tel:${captain.phone}');
                if (await canLaunchUrl(uri)) await launchUrl(uri);
              },
              icon: const Icon(Icons.phone),
              label: const Text('اتصال'),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pushNamed(AppRoutes.chat, arguments: order.id),
              icon: const Icon(Icons.chat),
              label: const Text('دردشة'),
            ),
          ),
        ],
        if (!isDelivered && !isCancelled) ...[
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => setState(() => _showCancelDialog = true),
              icon: const Icon(Icons.cancel),
              label: const Text('إلغاء'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.error,
                foregroundColor: theme.colorScheme.onError,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRatingSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Text('قيم الكابتن', style: theme.textTheme.titleMedium),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (i) {
                final star = i + 1;
                return IconButton(
                  icon: Icon(
                    star <= _rating ? Icons.star : Icons.star_border,
                    color: star <= _rating ? theme.colorScheme.secondary : theme.colorScheme.onSurfaceVariant,
                    size: 36.sp,
                  ),
                  onPressed: () => setState(() => _rating = star),
                );
              }),
            ),
            SizedBox(height: 12.h),
            ElevatedButton(
              onPressed: _isRating ? null : _submitRating,
              child: _isRating
                  ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.onPrimary))
                  : const Text('إرسال التقييم'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCancelDialog(ThemeData theme) {
    return Positioned.fill(
      child: Container(
        color: Colors.black26,
        child: Center(
          child: Card(
            margin: EdgeInsets.all(32.w),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('إلغاء الطلب', style: theme.textTheme.titleLarge),
                  SizedBox(height: 16.h),
                  TextField(
                    controller: _cancelReasonController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'سبب الإلغاء',
                      hintText: 'أدخل سبب إلغاء الطلب',
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => setState(() {
                          _showCancelDialog = false;
                          _cancelReasonController.clear();
                        }),
                        child: const Text('رجوع'),
                      ),
                      SizedBox(width: 12.w),
                      ElevatedButton(
                        onPressed: _isCancelling ? null : _cancelOrder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.error,
                          foregroundColor: theme.colorScheme.onError,
                        ),
                        child: _isCancelling
                            ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : const Text('تأكيد الإلغاء'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
