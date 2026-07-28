import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/subscription_provider.dart';
import '../../providers/captain_provider.dart';
import '../../../core/utils/helpers.dart';

class SubscriptionStatusScreen extends ConsumerStatefulWidget {
  const SubscriptionStatusScreen({super.key});

  @override
  ConsumerState<SubscriptionStatusScreen> createState() => _SubscriptionStatusScreenState();
}

class _SubscriptionStatusScreenState extends ConsumerState<SubscriptionStatusScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(subscriptionProvider.notifier).getStatus();
      ref.read(subscriptionProvider.notifier).getHistory();
      ref.read(captainProvider.notifier).getProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final subState = ref.watch(subscriptionProvider);
    final captainState = ref.watch(captainProvider);
    final subscription = subState.status;
    final captain = captainState.profile;
    final history = subState.history;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'حالة الاشتراك',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: subState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                _buildSubscriptionStatusCard(colorScheme, subscription, captain),
                SizedBox(height: 16.h),
                if (subscription?.status == 'approved' || captain?.isSubscribed == true)
                  _buildActiveSubscriptionInfo(colorScheme, captain),
                if (subscription?.status == 'pending')
                  _buildPendingInfo(colorScheme, subscription),
                if (subscription?.status == 'rejected')
                  _buildRejectedInfo(colorScheme, subscription),
                if (captain?.isSubscribed != true && subscription == null)
                  _buildNotSubscribedCard(colorScheme),
                SizedBox(height: 24.h),
                _buildSubscriptionInfoCard(colorScheme),
                SizedBox(height: 24.h),
                if (history.isNotEmpty) ...[
                  Text(
                    'سجل الاشتراكات',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  ...history.map((s) => _buildHistoryItem(colorScheme, s)),
                ],
              ],
            ),
    );
  }

  Widget _buildSubscriptionStatusCard(ColorScheme colorScheme, dynamic subscription, dynamic captain) {
    final isSubscribed = captain?.isSubscribed ?? false;
    final isPending = subscription?.status == 'pending' || captain?.status == 'pending';
    final isRejected = subscription?.status == 'rejected';

    String statusText;
    String statusDescription;
    Color statusColor;
    IconData statusIcon;

    if (isSubscribed) {
      statusText = 'اشتراكك نشط';
      statusDescription = 'يمكنك استقبال الطلبات';
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
    } else if (isPending) {
      statusText = 'قيد المراجعة';
      statusDescription = 'اشتراكك قيد المراجعة من قبل الإدارة';
      statusColor = Colors.orange;
      statusIcon = Icons.hourglass_empty;
    } else if (isRejected) {
      statusText = 'تم رفض الاشتراك';
      statusDescription = subscription?.reviewNote ?? 'لم يتم تقديم سبب';
      statusColor = colorScheme.error;
      statusIcon = Icons.cancel;
    } else {
      statusText = 'غير مشترك';
      statusDescription = 'اشترك الآن لاستقبال الطلبات';
      statusColor = colorScheme.onSurfaceVariant;
      statusIcon = Icons.subscriptions_outlined;
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(statusIcon, color: statusColor, size: 48.r),
            ),
            SizedBox(height: 16.h),
            Text(
              statusText,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              statusDescription,
              style: TextStyle(
                fontSize: 14.sp,
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveSubscriptionInfo(ColorScheme colorScheme, dynamic captain) {
    final expiresAt = captain?.subscriptionExpiresAt;
    if (expiresAt == null) return const SizedBox.shrink();

    final now = DateTime.now();
    final totalDays = 30;
    final daysLeft = expiresAt.difference(now).inDays;
    final progress = ((totalDays - daysLeft) / totalDays).clamp(0.0, 1.0);
    final isNearExpiry = daysLeft <= 7;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.verified, color: Colors.green, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  'تفاصيل الاشتراك',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildInfoRow(colorScheme, 'تاريخ الانتهاء', Helpers.formatDate(expiresAt)),
            SizedBox(height: 8.h),
            _buildInfoRow(colorScheme, 'الأيام المتبقية', '$daysLeft يوم'),
            SizedBox(height: 16.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8.h,
                backgroundColor: colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isNearExpiry ? Colors.orange : Colors.green,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'البداية',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  'النهاية',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (isNearExpiry) ...[
              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/captain/manual-subscription');
                  },
                  icon: Icon(Icons.refresh, size: 18.r),
                  label: Text(
                    'تجديد الاشتراك',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPendingInfo(ColorScheme colorScheme, dynamic subscription) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.orange, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  'ملاحظة',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              'لا يمكنك استقبال الطلبات حتى تتم الموافقة على اشتراكك',
              style: TextStyle(
                fontSize: 13.sp,
                color: colorScheme.onSurface,
              ),
            ),
            if (subscription != null) ...[
              SizedBox(height: 16.h),
              Divider(color: colorScheme.outlineVariant),
              SizedBox(height: 12.h),
              Text(
                'بيانات الدفع المقدمة',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 8.h),
              if (subscription.paymentMethod != null)
                _buildInfoRow(colorScheme, 'وسيلة الدفع', subscription.paymentMethod!),
              if (subscription.senderName != null)
                _buildInfoRow(colorScheme, 'اسم المرسل', subscription.senderName!),
              if (subscription.amount != null)
                _buildInfoRow(colorScheme, 'المبلغ', '${subscription.amount!.toStringAsFixed(0)} شيكل'),
              if (subscription.transactionDate != null)
                _buildInfoRow(colorScheme, 'تاريخ التحويل', Helpers.formatDate(subscription.transactionDate!)),
            ],
            SizedBox(height: 16.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showCancelSubscriptionDialog(),
                icon: Icon(Icons.cancel_outlined, size: 18.r),
                label: Text(
                  'إلغاء الطلب',
                  style: TextStyle(fontSize: 14.sp),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colorScheme.error,
                  side: BorderSide(color: colorScheme.error),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRejectedInfo(ColorScheme colorScheme, dynamic subscription) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.error_outline, color: colorScheme.error, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  'سبب الرفض',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.error,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              subscription?.reviewNote ?? 'لم يتم تحديد سبب',
              style: TextStyle(
                fontSize: 13.sp,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/captain/manual-subscription');
                },
                icon: Icon(Icons.refresh, size: 18.r),
                label: Text(
                  'إعادة إرسال الطلب',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotSubscribedCard(ColorScheme colorScheme) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.subscriptions, color: colorScheme.primary, size: 24.r),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    'اشتراك شهري بقيمة 10 شيكل للتمكن من استقبال الطلبات',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/captain/manual-subscription');
                },
                icon: Icon(Icons.payment, size: 18.r),
                label: Text(
                  'اشتراك الآن',
                  style: TextStyle(fontSize: 15.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionInfoCard(ColorScheme colorScheme) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'وسائل الدفع المقبولة',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            _buildPaymentMethodItem(colorScheme, Icons.phone_android, 'Jawwal Pay', '059xxxxxxx'),
            SizedBox(height: 8.h),
            _buildPaymentMethodItem(colorScheme, Icons.account_balance_wallet, 'PalPay', 'account@palpay.ps'),
            SizedBox(height: 8.h),
            _buildPaymentMethodItem(colorScheme, Icons.account_balance, 'بنك فلسطين', 'IBAN PSxxxxxxxxxxxxx'),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodItem(ColorScheme colorScheme, IconData icon, String name, String detail) {
    return Row(
      children: [
        Icon(icon, size: 20.r, color: colorScheme.primary),
        SizedBox(width: 10.w),
        Text(
          '$name: $detail',
          style: TextStyle(
            fontSize: 13.sp,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(ColorScheme colorScheme, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 13.sp,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(ColorScheme colorScheme, dynamic subscription) {
    final statusColors = {
      'approved': Colors.green,
      'pending': Colors.orange,
      'rejected': colorScheme.error,
      'expired': colorScheme.onSurfaceVariant,
    };
    final statusLabels = {
      'approved': 'مقبول',
      'pending': 'قيد المراجعة',
      'rejected': 'مرفوض',
      'expired': 'منتهي',
    };
    final color = statusColors[subscription.status] ?? colorScheme.onSurfaceVariant;

    return Card(
      margin: EdgeInsets.only(bottom: 8.h),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(
            subscription.status == 'approved' ? Icons.check : Icons.close,
            color: color,
            size: 20.r,
          ),
        ),
        title: Text(
          'اشتراك - ${subscription.amount?.toStringAsFixed(0) ?? '10'} شيكل',
          style: TextStyle(fontSize: 13.sp),
        ),
        subtitle: Text(
          statusLabels[subscription.status] ?? subscription.status ?? '',
          style: TextStyle(fontSize: 12.sp, color: color),
        ),
        trailing: subscription.createdAt != null
            ? Text(
                Helpers.formatDate(subscription.createdAt!),
                style: TextStyle(
                  fontSize: 11.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
              )
            : null,
      ),
    );
  }

  void _showCancelSubscriptionDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'إلغاء طلب الاشتراك',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'هل أنت متأكد من إلغاء طلب الاشتراك؟',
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
            child: Text('تأكيد الإلغاء', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }
}
