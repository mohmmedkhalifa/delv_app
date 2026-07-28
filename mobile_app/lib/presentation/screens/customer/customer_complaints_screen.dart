import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/complaint.dart';
import '../../widgets/status_badge.dart';

final _complaintsProvider = FutureProvider.autoDispose<List<Complaint>>((ref) async {
  final api = ref.watch(apiClientProvider);
  final res = await api.get('/user/complaints');
  final d = res.data;
  final list = d is List<dynamic> ? d : (d is Map<String, dynamic> ? d['data'] as List<dynamic>? ?? [] : []);
  return list.map((e) => Complaint.fromJson(e as Map<String, dynamic>)).toList();
});

class CustomerComplaintsScreen extends ConsumerStatefulWidget {
  const CustomerComplaintsScreen({super.key});

  @override
  ConsumerState<CustomerComplaintsScreen> createState() => _CustomerComplaintsScreenState();
}

class _CustomerComplaintsScreenState extends ConsumerState<CustomerComplaintsScreen> {
  bool _showForm = false;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _orderRefController = TextEditingController();
  final _captainRefController = TextEditingController();

  String _selectedCategory = 'مشكلة توصيل';
  final _categories = ['إساءة استخدام', 'احتيال', 'معلومات مزيفة', 'مشكلة توصيل', 'أخرى'];

  String? _evidencePath;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _orderRefController.dispose();
    _captainRefController.dispose();
    super.dispose();
  }

  String _translateCategory(String? cat) {
    switch (cat) {
      case 'إساءة استخدام': return 'abuse';
      case 'احتيال': return 'fraud';
      case 'معلومات مزيفة': return 'fake_info';
      case 'مشكلة توصيل': return 'delivery_issue';
      case 'أخرى': return 'other';
      default: return cat ?? 'other';
    }
  }

  String _categoryLabel(String? cat) => cat ?? '---';

  IconData _categoryIcon(String? cat) {
    switch (cat) {
      case 'إساءة استخدام': return Icons.face;
      case 'احتيال': return Icons.monetization_on;
      case 'معلومات مزيفة': return Icons.info_outline;
      case 'مشكلة توصيل': return Icons.delivery_dining;
      case 'أخرى': return Icons.more_horiz;
      default: return Icons.report;
    }
  }

  Future<void> _pickEvidence() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1024, maxHeight: 1024);
    if (image != null) {
      setState(() => _evidencePath = image.path);
    }
  }

  Future<void> _submitComplaint() async {
    if (_titleController.text.trim().isEmpty) {
      _showError('يرجى إدخال عنوان الشكوى');
      return;
    }
    if (_descriptionController.text.trim().isEmpty) {
      _showError('يرجى إدخال وصف الشكوى');
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final api = ref.read(apiClientProvider);

      String? evidenceUrl;
      if (_evidencePath != null) {
        final formData = FormData.fromMap({
          'file': await MultipartFile.fromFile(_evidencePath!, filename: 'evidence.jpg'),
        });
        final uploadRes = await api.upload('/uploads', data: formData);
        final uploadData = uploadRes.data;
        final uploadBody = uploadData is Map<String, dynamic> ? (uploadData['data'] as Map<String, dynamic>? ?? uploadData) : uploadData;
        evidenceUrl = uploadBody['url'] as String?;
      }

      await api.post('/user/complaints', data: {
        'category': _translateCategory(_selectedCategory),
        'title': _titleController.text,
        'description': _descriptionController.text,
        'orderId': _orderRefController.text.isNotEmpty ? _orderRefController.text : null,
        'captainId': _captainRefController.text.isNotEmpty ? _captainRefController.text : null,
        if (evidenceUrl != null) 'evidence': evidenceUrl,
      });

      ref.invalidate(_complaintsProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم إرسال الشكوى بنجاح')),
        );
        _resetForm();
      }
    } catch (e) {
      _showError('فشل في إرسال الشكوى: $e');
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _resetForm() {
    setState(() {
      _showForm = false;
      _titleController.clear();
      _descriptionController.clear();
      _orderRefController.clear();
      _captainRefController.clear();
      _evidencePath = null;
      _selectedCategory = 'مشكلة توصيل';
    });
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Theme.of(context).colorScheme.error),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final complaintsAsync = ref.watch(_complaintsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الشكاوى'),
        actions: [
          if (!_showForm)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => setState(() => _showForm = true),
              tooltip: 'شكوى جديدة',
            ),
        ],
      ),
      body: _showForm ? _buildForm(theme) : _buildList(theme, complaintsAsync),
      floatingActionButton: _showForm
          ? null
          : FloatingActionButton.extended(
              onPressed: () => setState(() => _showForm = true),
              icon: const Icon(Icons.add),
              label: const Text('تقديم شكوى'),
            ),
    );
  }

  Widget _buildList(ThemeData theme, AsyncValue<List<Complaint>> complaintsAsync) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(_complaintsProvider);
      },
      child: complaintsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('خطأ: $e')),
        data: (complaints) {
          if (complaints.isEmpty) {
            return _buildEmptyState(theme);
          }
          return ListView.builder(
            padding: EdgeInsets.all(16.w),
            itemCount: complaints.length,
            itemBuilder: (_, i) {
              final complaint = complaints[i];
              return _buildComplaintCard(theme, complaint);
            },
          );
        },
      ),
    );
  }

  Widget _buildComplaintCard(ThemeData theme, Complaint complaint) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () => _showComplaintDetail(theme, complaint),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(_categoryIcon(complaint.category), size: 20.sp, color: theme.colorScheme.primary),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      complaint.title ?? 'شكوى',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  ComplaintStatusBadge(status: complaint.status),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Text(_categoryLabel(complaint.category), style: theme.textTheme.bodySmall),
                  const Spacer(),
                  if (complaint.createdAt != null) ...[
                    Icon(Icons.access_time, size: 14.sp, color: theme.colorScheme.onSurfaceVariant),
                    SizedBox(width: 4.w),
                    Text(
                      Helpers.timeAgo(complaint.createdAt!),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
              if (complaint.description != null && complaint.description!.isNotEmpty) ...[
                SizedBox(height: 8.h),
                Text(
                  complaint.description!,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showComplaintDetail(ThemeData theme, Complaint complaint) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40.w, height: 4.h,
                  decoration: BoxDecoration(color: theme.colorScheme.outlineVariant, borderRadius: BorderRadius.circular(2.r)),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Text(complaint.title ?? 'شكوى', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                  ),
                  ComplaintStatusBadge(status: complaint.status, fontSize: 14),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(_categoryIcon(complaint.category), size: 18.sp, color: theme.colorScheme.primary),
                  SizedBox(width: 6.w),
                  Text(_categoryLabel(complaint.category), style: theme.textTheme.bodyMedium),
                  const Spacer(),
                  if (complaint.createdAt != null) Text(Helpers.formatDate(complaint.createdAt!), style: theme.textTheme.bodySmall),
                ],
              ),
              SizedBox(height: 16.h),
              if (complaint.description != null) ...[
                Text('الوصف', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                SizedBox(height: 4.h),
                Text(complaint.description!, style: theme.textTheme.bodyMedium),
                SizedBox(height: 12.h),
              ],
              if (complaint.orderId != null) ...[
                Row(
                  children: [
                    Icon(Icons.receipt, size: 16.sp, color: theme.colorScheme.onSurfaceVariant),
                    SizedBox(width: 6.w),
                    Text('رقم الطلب: ${complaint.orderId}', style: theme.textTheme.bodySmall),
                  ],
                ),
                SizedBox(height: 4.h),
              ],
              if (complaint.captainId != null) ...[
                Row(
                  children: [
                    Icon(Icons.person, size: 16.sp, color: theme.colorScheme.onSurfaceVariant),
                    SizedBox(width: 6.w),
                    Text('رقم الكابتن: ${complaint.captainId}', style: theme.textTheme.bodySmall),
                  ],
                ),
              ],
              if (complaint.resolutionNotes != null && complaint.resolutionNotes!.isNotEmpty) ...[
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ملاحظات الإدارة', style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
                      SizedBox(height: 4.h),
                      Text(complaint.resolutionNotes!, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() => _showForm = false),
              ),
              SizedBox(width: 8.w),
              Text('تقديم شكوى', style: theme.textTheme.headlineSmall),
            ],
          ),
          SizedBox(height: 16.h),
          Text('التصنيف', style: theme.textTheme.titleMedium),
          SizedBox(height: 8.h),
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.category)),
            items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (v) => setState(() => _selectedCategory = v!),
          ),
          SizedBox(height: 16.h),
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'عنوان الشكوى',
              hintText: 'أدخل عنواناً للشكوى',
              prefixIcon: Icon(Icons.title),
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _descriptionController,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'الوصف',
              hintText: 'اشرح تفاصيل الشكوى بالكامل',
              alignLabelWithHint: true,
            ),
          ),
          SizedBox(height: 16.h),
          Text('معلومات إضافية (اختياري)', style: theme.textTheme.titleMedium),
          SizedBox(height: 8.h),
          TextFormField(
            controller: _orderRefController,
            decoration: const InputDecoration(
              labelText: 'رقم الطلب',
              hintText: 'رقم الطلب المرتبط بالشكوى',
              prefixIcon: Icon(Icons.receipt),
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _captainRefController,
            decoration: const InputDecoration(
              labelText: 'الكابتن',
              hintText: 'معرف الكابتن المرتبط بالشكوى',
              prefixIcon: Icon(Icons.person),
            ),
          ),
          SizedBox(height: 16.h),
          Text('صورة دليل (اختياري)', style: theme.textTheme.titleMedium),
          SizedBox(height: 8.h),
          OutlinedButton.icon(
            onPressed: _pickEvidence,
            icon: const Icon(Icons.image),
            label: Text(_evidencePath != null ? 'تم اختيار صورة' : 'اختيار صورة'),
          ),
          if (_evidencePath != null) ...[
            SizedBox(height: 8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child:                 Image.file(
                File(_evidencePath!),
                height: 120.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
          SizedBox(height: 24.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isSubmitting ? null : _submitComplaint,
              icon: _isSubmitting
                  ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.onPrimary))
                  : const Icon(Icons.send),
              label: Text(_isSubmitting ? 'جاري الإرسال...' : 'إرسال الشكوى'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
            ),
          ),
          SizedBox(height: 32.h),
        ],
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
            Icon(Icons.report_outlined, size: 80.sp, color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
            SizedBox(height: 16.h),
            Text('لا توجد شكاوى', style: theme.textTheme.titleLarge),
            SizedBox(height: 8.h),
            Text(
              'لم تقم بتقديم أي شكاوى بعد',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
