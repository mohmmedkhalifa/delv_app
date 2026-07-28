import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/subscription_provider.dart';
import '../../../core/config/app_config.dart';

class ManualSubscriptionScreen extends ConsumerStatefulWidget {
  const ManualSubscriptionScreen({super.key});

  @override
  ConsumerState<ManualSubscriptionScreen> createState() => _ManualSubscriptionScreenState();
}

class _ManualSubscriptionScreenState extends ConsumerState<ManualSubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedPaymentMethod;
  final _senderNameController = TextEditingController();
  final _amountController = TextEditingController(text: AppConfig.subscriptionAmount.toStringAsFixed(0));
  DateTime? _transactionDate;
  String? _receiptImagePath;
  bool _isSubmitting = false;

  final List<Map<String, String>> _paymentMethods = [
    {'key': 'jawwal_pay', 'name': 'Jawwal Pay', 'detail': '059xxxxxxx'},
    {'key': 'palpay', 'name': 'PalPay', 'detail': 'account@palpay.ps'},
    {'key': 'bank_of_palestine', 'name': 'بنك فلسطين', 'detail': 'IBAN PSxxxxxxxxxxxxx'},
  ];

  @override
  void dispose() {
    _senderNameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now(),
      locale: const Locale('ar'),
    );
    if (picked != null) {
      setState(() => _transactionDate = picked);
    }
  }

  Future<void> _pickImage() async {
    setState(() {
      _receiptImagePath = 'assets/images/receipt_placeholder.png';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم اختيار الصورة', style: TextStyle(fontSize: 14.sp)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('يرجى اختيار وسيلة الدفع', style: TextStyle(fontSize: 14.sp)),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await ref.read(subscriptionProvider.notifier).submitPayment(
        paymentMethod: _selectedPaymentMethod!,
        amount: double.tryParse(_amountController.text) ?? AppConfig.subscriptionAmount,
        senderName: _senderNameController.text,
        transactionDate: _transactionDate,
        paymentProofImage: _receiptImagePath,
      );

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 64.r,
                ),
                SizedBox(height: 16.h),
                Text(
                  'تم إرسال طلب الاشتراك بنجاح',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'قيد المراجعة',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange,
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  'سيتم مراجعة طلبك من قبل الإدارة والرد عليك قريباً',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
                child: Text(
                  'تم',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('حدث خطأ: $e', style: TextStyle(fontSize: 14.sp)),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'اشتراك يدوي',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            Card(
              color: colorScheme.primaryContainer,
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: colorScheme.onPrimaryContainer,
                      size: 24.r,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        'قم بتحويل ${AppConfig.subscriptionAmount.toStringAsFixed(0)} شيكل على إحدى وسائل الدفع التالية:',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'وسائل الدفع',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            ..._paymentMethods.map((method) => Card(
              margin: EdgeInsets.only(bottom: 8.h),
              child: Padding(
                padding: EdgeInsets.all(14.w),
                child: Row(
                  children: [
                    Icon(
                      method['key'] == 'jawwal_pay'
                          ? Icons.phone_android
                          : method['key'] == 'palpay'
                              ? Icons.account_balance_wallet
                              : Icons.account_balance,
                      color: colorScheme.primary,
                      size: 24.r,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            method['name']!,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            method['detail']!,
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
            )),
            SizedBox(height: 24.h),
            Text(
              'بيانات التحويل',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            DropdownButtonFormField<String>(
              value: _selectedPaymentMethod,
              decoration: InputDecoration(
                labelText: 'وسيلة الدفع',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
              hint: Text('اختر وسيلة الدفع', style: TextStyle(fontSize: 13.sp)),
              items: _paymentMethods.map((m) => DropdownMenuItem(
                value: m['key'],
                child: Text(m['name']!, style: TextStyle(fontSize: 13.sp)),
              )).toList(),
              onChanged: (v) => setState(() => _selectedPaymentMethod = v),
              validator: (v) => v == null ? 'يرجى اختيار وسيلة الدفع' : null,
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: _senderNameController,
              decoration: InputDecoration(
                labelText: 'اسم المرسل',
                labelStyle: TextStyle(fontSize: 13.sp),
                hintText: 'الاسم الكامل كما في الإيصال',
                hintStyle: TextStyle(fontSize: 13.sp),
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'اسم المرسل مطلوب' : null,
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'قيمة التحويل',
                labelStyle: TextStyle(fontSize: 13.sp),
                hintText: AppConfig.subscriptionAmount.toStringAsFixed(0),
                hintStyle: TextStyle(fontSize: 13.sp),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'قيمة التحويل مطلوبة';
                final amount = double.tryParse(v);
                if (amount == null || amount <= 0) return 'قيمة غير صالحة';
                return null;
              },
            ),
            SizedBox(height: 16.h),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(12.r),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'تاريخ التحويل',
                  labelStyle: TextStyle(fontSize: 13.sp),
                  suffixIcon: Icon(
                    Icons.calendar_today,
                    color: colorScheme.onSurfaceVariant,
                    size: 20.r,
                  ),
                ),
                child: Text(
                  _transactionDate != null
                      ? '${_transactionDate!.year}/${_transactionDate!.month.toString().padLeft(2, '0')}/${_transactionDate!.day.toString().padLeft(2, '0')}'
                      : 'اختر التاريخ',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: _transactionDate != null
                        ? colorScheme.onSurface
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(12.r),
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.5),
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                  color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                ),
                child: Column(
                  children: [
                    Icon(
                      _receiptImagePath != null
                          ? Icons.image
                          : Icons.cloud_upload_outlined,
                      size: 40.r,
                      color: _receiptImagePath != null
                          ? Colors.green
                          : colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      _receiptImagePath != null
                          ? 'تم اختيار الصورة'
                          : 'صورة إشعار التحويل',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: _receiptImagePath != null
                            ? Colors.green
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'jpg, png, webp (حد أقصى 5MB)',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 32.h),
            SizedBox(
              width: double.infinity,
              height: 52.h,
              child: FilledButton.icon(
                onPressed: _isSubmitting ? null : _submit,
                icon: _isSubmitting
                    ? SizedBox(
                        width: 20.r,
                        height: 20.r,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.onPrimary,
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(
                  _isSubmitting ? 'جاري الإرسال...' : 'إرسال طلب الاشتراك',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
