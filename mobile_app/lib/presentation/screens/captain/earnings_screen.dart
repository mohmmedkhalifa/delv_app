import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/captain_provider.dart';
import '../../../core/utils/helpers.dart';

class EarningsScreen extends ConsumerStatefulWidget {
  const EarningsScreen({super.key});

  @override
  ConsumerState<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends ConsumerState<EarningsScreen> {
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(captainProvider.notifier).getEarnings();
      ref.read(captainProvider.notifier).getOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final state = ref.watch(captainProvider);
    final orders = state.orders;
    final stats = state.stats;

    final totalEarnings = stats?['totalEarnings'] as double? ?? 0.0;
    final todayEarnings = stats?['todayEarnings'] as double? ?? 0.0;
    final weekEarnings = stats?['weekEarnings'] as double? ?? 0.0;
    final monthEarnings = stats?['monthEarnings'] as double? ?? 0.0;
    final commissionRate = state.profile?.commissionRate ?? 0.0;

    final completedOrders = orders
        .where((o) =>
            (o.status == 'delivered' || o.status == 'completed') &&
            _matchesFilter(o.createdAt))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الأرباح',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                _buildSummaryCards(colorScheme, totalEarnings, todayEarnings, weekEarnings, monthEarnings),
                SizedBox(height: 20.h),
                _buildEarningsChart(colorScheme, weekEarnings, monthEarnings),
                SizedBox(height: 20.h),
                _buildCommissionInfo(colorScheme, commissionRate),
                SizedBox(height: 20.h),
                _buildFilterRow(colorScheme),
                SizedBox(height: 12.h),
                ...completedOrders.map((o) => _buildEarningItem(colorScheme, o)),
                if (completedOrders.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    child: Center(
                      child: Text(
                        'لا توجد أرباح مسجلة',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildSummaryCards(ColorScheme colorScheme,
      double total, double today, double week, double month) {
    return Column(
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Text(
                  'إجمالي الأرباح',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '${total.toStringAsFixed(0)} شيكل',
                  style: TextStyle(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(child: _buildMiniStatCard(colorScheme, 'أرباح اليوم', today, Icons.today, colorScheme.primary)),
            SizedBox(width: 12.w),
            Expanded(child: _buildMiniStatCard(colorScheme, 'أرباح الأسبوع', week, Icons.date_range, colorScheme.secondary)),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(child: _buildMiniStatCard(colorScheme, 'أرباح الشهر', month, Icons.calendar_month, Colors.teal)),
            SizedBox(width: 12.w),
            Expanded(child: _buildMiniStatCard(colorScheme, 'عدد الطلبات', total > 0 ? (total / 30).roundToDouble() : 0, Icons.receipt_long, Colors.purple)),
          ],
        ),
      ],
    );
  }

  Widget _buildMiniStatCard(ColorScheme colorScheme, String label, double value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20.r),
            SizedBox(height: 8.h),
            Text(
              '${value.toStringAsFixed(0)} شيكل',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEarningsChart(ColorScheme colorScheme, double weekEarnings, double monthEarnings) {
    final weekDays = ['السبت', 'الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];
    final dayAbbr = ['س', 'ح', 'ن', 'ث', 'ر', 'خ', 'ج'];
    final values = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0];

    final orders = ref.read(captainProvider).orders;
    final completed = orders.where((o) =>
        o.status == 'delivered' || o.status == 'completed');
    final now = DateTime.now();
    final weekStart = DateTime(now.year, now.month, now.day - now.weekday + 1);
    final weekEnd = weekStart.add(const Duration(days: 7));
    for (final order in completed) {
      if (order.createdAt != null && !order.createdAt!.isBefore(weekStart) && order.createdAt!.isBefore(weekEnd)) {
        final weekday = order.createdAt!.weekday;
        if (weekday >= 1 && weekday <= 7) {
          values[weekday - 1] += (order.deliveryFee ?? 0.0);
        }
      }
    }

    final maxValue = values.reduce((a, b) => a > b ? a : b);
    final chartHeight = 150.h;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'أرباح هذا الأسبوع',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: chartHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(7, (i) {
                  final height = maxValue > 0
                      ? (values[i] / maxValue) * (chartHeight - 20)
                      : 0.0;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (values[i] > 0)
                            Text(
                              values[i].toStringAsFixed(0),
                              style: TextStyle(
                                fontSize: 8.sp,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          SizedBox(height: 2.h),
                          Container(
                            height: height.clamp(4.0, chartHeight - 20),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(alpha: 0.7 + (values[i] / (maxValue > 0 ? maxValue : 1)) * 0.3),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(4.r),
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            dayAbbr[i],
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommissionInfo(ColorScheme colorScheme, double rate) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Icon(Icons.percent, size: 24.r, color: colorScheme.onSurfaceVariant),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'نسبة العمولة: ${(rate * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'يتم خصم نسبة العمولة من قيمة كل طلب مكتمل',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterRow(ColorScheme colorScheme) {
    final filters = [
      {'key': 'all', 'label': 'الكل'},
      {'key': 'today', 'label': 'اليوم'},
      {'key': 'week', 'label': 'هذا الأسبوع'},
      {'key': 'month', 'label': 'هذا الشهر'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((f) {
          final isSelected = _selectedFilter == f['key'];
          return Padding(
            padding: EdgeInsets.only(left: 8.w),
            child: FilterChip(
              label: Text(f['label']!, style: TextStyle(fontSize: 12.sp)),
              selected: isSelected,
              onSelected: (_) => setState(() => _selectedFilter = f['key']!),
            ),
          );
        }).toList(),
      ),
    );
  }

  bool _matchesFilter(DateTime? date) {
    if (_selectedFilter == 'all') return true;
    if (date == null) return false;
    final now = DateTime.now();
    switch (_selectedFilter) {
      case 'today':
        return date.year == now.year && date.month == now.month && date.day == now.day;
      case 'week':
        final weekStart = now.subtract(Duration(days: now.weekday - 1));
        return date.isAfter(weekStart.subtract(const Duration(days: 1)));
      case 'month':
        return date.year == now.year && date.month == now.month;
      default:
        return true;
    }
  }

  Widget _buildEarningItem(ColorScheme colorScheme, dynamic order) {
    final date = order.createdAt != null
        ? Helpers.formatDate(order.createdAt as DateTime)
        : '';
    return Card(
      margin: EdgeInsets.only(bottom: 8.h),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(Icons.check_circle, color: Colors.green, size: 20.r),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'توصيل من ${order.pickupAddress ?? ''}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '+${(order.deliveryFee ?? 0.0).toStringAsFixed(0)} شيكل',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
