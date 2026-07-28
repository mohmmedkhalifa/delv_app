import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/complaint_provider.dart';
import '../../providers/captain_provider.dart';
import '../../../core/utils/helpers.dart';

class CaptainComplaintsScreen extends ConsumerStatefulWidget {
  const CaptainComplaintsScreen({super.key});

  @override
  ConsumerState<CaptainComplaintsScreen> createState() => _CaptainComplaintsScreenState();
}

class _CaptainComplaintsScreenState extends ConsumerState<CaptainComplaintsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(complaintProvider.notifier).getComplaints();
      ref.read(captainProvider.notifier).getOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final complaintState = ref.watch(complaintProvider);
    final complaints = complaintState.complaints;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الشكاوى',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateComplaintDialog(),
        icon: const Icon(Icons.add),
        label: Text(
          'شكوى جديدة',
          style: TextStyle(fontSize: 13.sp),
        ),
      ),
      body: complaintState.isLoading && complaints.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : complaints.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: 64.r,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'لا توجد شكاوى',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'يمكنك تقديم شكوى عند الحاجة',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(complaintProvider.notifier).getComplaints();
                  },
                  child: ListView.builder(
                    padding: EdgeInsets.fromLTRB(16.w, 16.w, 16.w, 80.h),
                    itemCount: complaints.length,
                    itemBuilder: (context, index) =>
                        _buildComplaintCard(colorScheme, complaints[index]),
                  ),
                ),
    );
  }

  Widget _buildComplaintCard(ColorScheme colorScheme, dynamic complaint) {
    final statusColors = {
      'pending': Colors.orange,
      'under_review': Colors.blue,
      'resolved': Colors.green,
      'rejected': colorScheme.error,
    };
    final statusLabels = {
      'pending': 'قيد المراجعة',
      'under_review': 'قيد المعالجة',
      'resolved': 'تم الحل',
      'rejected': 'مرفوض',
    };
    final statusColor = statusColors[complaint.status] ?? colorScheme.onSurfaceVariant;

    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    complaint.status == 'resolved'
                        ? Icons.check_circle
                        : complaint.status == 'rejected'
                            ? Icons.cancel
                            : Icons.hourglass_empty,
                    color: statusColor,
                    size: 20.r,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        complaint.title ?? 'شكوى',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        complaint.category ?? '',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    statusLabels[complaint.status] ?? complaint.status ?? '',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            if (complaint.description != null && complaint.description!.isNotEmpty) ...[
              SizedBox(height: 12.h),
              Text(
                complaint.description!,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: colorScheme.onSurface,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (complaint.resolutionNotes != null && complaint.resolutionNotes!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.reply, size: 16.r, color: Colors.green.shade700),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        complaint.resolutionNotes!,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.green.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Icons.access_time, size: 14.r, color: colorScheme.onSurfaceVariant),
                SizedBox(width: 4.w),
                Text(
                  complaint.createdAt != null
                      ? Helpers.timeAgo(complaint.createdAt as DateTime)
                      : '',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                if (complaint.orderId != null) ...[
                  SizedBox(width: 16.w),
                  Icon(Icons.receipt, size: 14.r, color: colorScheme.onSurfaceVariant),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      'طلب رقم: ${complaint.orderId!.length > 8 ? complaint.orderId!.substring(0, 8) : complaint.orderId}',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateComplaintDialog() {
    final captainState = ref.read(captainProvider);
    final orders = captainState.orders
        .where((o) => o.status == 'delivered' || o.status == 'completed')
        .toList();

    String? selectedOrderId;
    String selectedCategory = 'service';
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    bool isSubmitting = false;

    final categories = [
      {'key': 'service', 'label': 'جودة الخدمة'},
      {'key': 'behavior', 'label': 'سلوك العميل'},
      {'key': 'payment', 'label': 'مشكلة في الدفع'},
      {'key': 'cancel', 'label': 'إلغاء غير مبرر'},
      {'key': 'other', 'label': 'أخرى'},
    ];

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            'تقديم شكوى على عميل',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (orders.isNotEmpty) ...[
                  Text(
                    'الطلب (اختياري)',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  DropdownButtonFormField<String>(
                    value: selectedOrderId,
                    decoration: InputDecoration(
                      hintText: 'اختر الطلب',
                      hintStyle: TextStyle(fontSize: 13.sp),
                    ),
                    items: orders.map((o) => DropdownMenuItem(
                      value: o.id,
                      child: Text(
                        '${o.pickupAddress ?? ''} → ${o.deliveryAddress ?? ''}',
                        style: TextStyle(fontSize: 12.sp),
                        overflow: TextOverflow.ellipsis,
                      ),
                    )).toList(),
                    onChanged: (v) => setDialogState(() => selectedOrderId = v),
                  ),
                  SizedBox(height: 16.h),
                ],
                Text(
                  'تصنيف الشكوى',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 8.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 4.h,
                  children: categories.map((cat) {
                    final isSelected = selectedCategory == cat['key'];
                    return ChoiceChip(
                      label: Text(cat['label']!, style: TextStyle(fontSize: 12.sp)),
                      selected: isSelected,
                      onSelected: (_) => setDialogState(() => selectedCategory = cat['key']!),
                    );
                  }).toList(),
                ),
                SizedBox(height: 16.h),
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: 'عنوان الشكوى',
                    labelStyle: TextStyle(fontSize: 13.sp),
                    hintText: 'ملخص مختصر للشكوى',
                    hintStyle: TextStyle(fontSize: 13.sp),
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'وصف الشكوى',
                    labelStyle: TextStyle(fontSize: 13.sp),
                    hintText: 'اشرح تفاصيل الشكوى...',
                    hintStyle: TextStyle(fontSize: 13.sp),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: isSubmitting ? null : () => Navigator.pop(ctx),
              child: Text('إلغاء', style: TextStyle(fontSize: 14.sp)),
            ),
            FilledButton(
              onPressed: isSubmitting
                  ? null
                  : () async {
                      if (titleController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('يرجى إدخال عنوان الشكوى', style: TextStyle(fontSize: 14.sp)),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Theme.of(context).colorScheme.error,
                          ),
                        );
                        return;
                      }
                      setDialogState(() => isSubmitting = true);

                      final captain = ref.read(captainProvider).profile;
                      await ref.read(complaintProvider.notifier).createComplaint(
                        complainantId: captain?.id ?? '',
                        complainantType: 'captain',
                        orderId: selectedOrderId,
                        category: selectedCategory,
                        title: titleController.text,
                        description: descriptionController.text,
                      );

                      if (ctx.mounted) Navigator.pop(ctx);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('تم تقديم الشكوى بنجاح', style: TextStyle(fontSize: 14.sp)),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
              child: isSubmitting
                  ? SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    )
                  : Text('إرسال', style: TextStyle(fontSize: 14.sp)),
            ),
          ],
        ),
      ),
    );
  }
}
