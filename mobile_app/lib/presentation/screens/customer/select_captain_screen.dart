import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:latlong2/latlong.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/captain.dart';
import '../../../domain/entities/order.dart';

final _captainsProvider = FutureProvider.autoDispose.family<List<Captain>, String?>((ref, orderId) async {
  final api = ref.watch(apiClientProvider);
  final res = await api.get('/captains/available');
  final d = res.data;
  final list = d is List<dynamic> ? d : (d is Map<String, dynamic> ? d['data'] as List<dynamic>? ?? [] : []);
  return list.map((e) => Captain.fromJson(e as Map<String, dynamic>)).toList();
});

final _orderForCaptainProvider = FutureProvider.autoDispose.family<Order?, String>((ref, orderId) async {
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

enum _SortBy { rating, distance }

class SelectCaptainScreen extends ConsumerStatefulWidget {
  final String orderId;

  const SelectCaptainScreen({super.key, required this.orderId});

  @override
  ConsumerState<SelectCaptainScreen> createState() => _SelectCaptainScreenState();
}

class _SelectCaptainScreenState extends ConsumerState<SelectCaptainScreen> {
  _SortBy _sortBy = _SortBy.rating;
  String? _selectedCaptainId;
  bool _isConfirming = false;

  IconData _vehicleIcon(String? type) {
    switch (type) {
      case 'دراجة نارية':
      case 'motorcycle':
        return Icons.motorcycle;
      case 'سيارة':
      case 'car':
        return Icons.directions_car;
      case 'شاحنة':
      case 'truck':
        return Icons.local_shipping;
      case 'دراجة هوائية':
      case 'bicycle':
        return Icons.pedal_bike;
      default:
        return Icons.directions_car;
    }
  }

  String _vehicleLabel(String? type) {
    if (type == null) return '---';
    switch (type) {
      case 'motorcycle': return 'دراجة نارية';
      case 'car': return 'سيارة';
      case 'truck': return 'شاحنة';
      case 'bicycle': return 'دراجة هوائية';
      default: return type;
    }
  }

  double _distanceInMeters(Captain c, Order? order) {
    if (c.latitude == null || c.longitude == null || order?.pickupLatitude == null || order?.pickupLongitude == null) {
      return double.infinity;
    }
    final cPos = LatLng(c.latitude!, c.longitude!);
    final pPos = LatLng(order!.pickupLatitude!, order.pickupLongitude!);
    final distance = Distance();
    return distance(cPos, pPos);
  }

  int _estimatedMinutes(double distanceMeters) {
    const avgSpeedKmh = 30.0;
    final hours = distanceMeters / 1000 / avgSpeedKmh;
    return (hours * 60).ceil();
  }

  Future<void> _confirmSelection() async {
    if (_selectedCaptainId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى اختيار كابتن')),
      );
      return;
    }
    setState(() => _isConfirming = true);
    try {
      final api = ref.read(apiClientProvider);
      await api.post('/orders/${widget.orderId}/assign', data: {
        'captainId': _selectedCaptainId,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم اختيار الكابتن بنجاح')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل في تأكيد الاختيار: $e'), backgroundColor: Theme.of(context).colorScheme.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isConfirming = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final orderAsync = ref.watch(_orderForCaptainProvider(widget.orderId));
    final captainsAsync = ref.watch(_captainsProvider(widget.orderId));
    final order = orderAsync.valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('اختيار كابتن')),
      body: Column(
        children: [
          _buildSortBar(theme),
          Expanded(
            child: captainsAsync.when(
              loading: () => _buildShimmer(),
              error: (e, _) => Center(child: Text('خطأ: $e')),
              data: (captains) {
                if (captains.isEmpty) return _buildEmptyState(theme);

                final sorted = List<Captain>.from(captains)..sort((a, b) {
                  if (_sortBy == _SortBy.rating) {
                    return (b.rating ?? 0).compareTo(a.rating ?? 0);
                  }
                  return _distanceInMeters(a, order).compareTo(_distanceInMeters(b, order));
                });

                return ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: sorted.length,
                  itemBuilder: (_, i) {
                    final captain = sorted[i];
                    final dist = _distanceInMeters(captain, order);
                    final eta = _estimatedMinutes(dist);
                    final isSelected = _selectedCaptainId == captain.id;

                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: isSelected
                            ? BorderSide(color: theme.colorScheme.primary, width: 2)
                            : BorderSide.none,
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12.r),
                        onTap: () => setState(() => _selectedCaptainId = captain.id),
                        child: Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 28.r,
                                    backgroundColor: theme.colorScheme.primaryContainer,
                                    backgroundImage: captain.profileImage != null
                                        ? NetworkImage(captain.profileImage!)
                                        : null,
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
                                            Icon(_vehicleIcon(captain.vehicleType), size: 16.sp, color: theme.colorScheme.onSurfaceVariant),
                                            SizedBox(width: 4.w),
                                            Text(_vehicleLabel(captain.vehicleType), style: theme.textTheme.bodySmall),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (isSelected)
                                    Icon(Icons.check_circle, color: theme.colorScheme.primary, size: 24.sp),
                                ],
                              ),
                              SizedBox(height: 12.h),
                              Row(
                                children: [
                                  _buildInfoChip(
                                    theme,
                                    Icons.star,
                                    captain.rating != null ? captain.rating!.toStringAsFixed(1) : '---',
                                    theme.colorScheme.secondary,
                                  ),
                                  SizedBox(width: 8.w),
                                  if (dist != double.infinity) ...[
                                    _buildInfoChip(theme, Icons.near_me, Helpers.formatDistance(dist), theme.colorScheme.primary),
                                    SizedBox(width: 8.w),
                                    _buildInfoChip(theme, Icons.access_time, '$eta دقيقة', theme.colorScheme.onSurfaceVariant),
                                  ],
                                  if (captain.totalOrders != null) ...[
                                    SizedBox(width: 8.w),
                                    _buildInfoChip(theme, Icons.receipt, '${captain.totalOrders} طلب', theme.colorScheme.onSurfaceVariant),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: ElevatedButton(
            onPressed: _isConfirming || _selectedCaptainId == null ? null : _confirmSelection,
            child: _isConfirming
                ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.onPrimary))
                : Text('تأكيد الاختيار'),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(ThemeData theme, IconData icon, String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.sp, color: color),
          SizedBox(width: 4.w),
          Text(label, style: TextStyle(fontSize: 11.sp, color: color, fontWeight: FontWeight.w600, fontFamily: 'Cairo')),
        ],
      ),
    );
  }

  Widget _buildSortBar(ThemeData theme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      child: Row(
        children: [
          Text('ترتيب حسب:', style: theme.textTheme.bodyMedium),
          SizedBox(width: 12.w),
          ChoiceChip(
            label: const Text('التقييم'),
            selected: _sortBy == _SortBy.rating,
            onSelected: (_) => setState(() => _sortBy = _SortBy.rating),
          ),
          SizedBox(width: 8.w),
          ChoiceChip(
            label: const Text('المسافة'),
            selected: _sortBy == _SortBy.distance,
            onSelected: (_) => setState(() => _sortBy = _SortBy.distance),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer() {
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: 4,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Container(
            height: 140.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_search, size: 80.sp, color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
            SizedBox(height: 16.h),
            Text(
              'لا يوجد كباتن متاحون حالياً',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              'يرجى المحاولة لاحقاً أو توسيع نطاق البحث',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            OutlinedButton.icon(
              onPressed: () {
                ref.invalidate(_captainsProvider(widget.orderId));
              },
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}
