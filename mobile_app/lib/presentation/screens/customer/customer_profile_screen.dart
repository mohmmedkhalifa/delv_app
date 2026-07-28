import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../core/storage/local_storage.dart';
import '../../../domain/entities/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import 'customer_providers.dart';

final _profileProvider = FutureProvider.autoDispose<User?>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final res = await api.get('/user/profile');
    final d = res.data;
    final b = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
    return User.fromJson(b as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});

class CustomerProfileScreen extends ConsumerStatefulWidget {
  const CustomerProfileScreen({super.key});

  @override
  ConsumerState<CustomerProfileScreen> createState() => _CustomerProfileScreenState();
}

class _CustomerProfileScreenState extends ConsumerState<CustomerProfileScreen> {
  bool _isEditing = false;
  bool _isSaving = false;
  bool _showChangePassword = false;
  bool _notificationsEnabled = true;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();

  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserData();
      _loadSettings();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _loadUserData() {
    final user = ref.read(authProvider).user;
    if (user != null) {
      _nameController.text = user.fullName;
      _emailController.text = user.email ?? '';
      _addressController.text = user.address ?? '';
      _phoneController.text = user.phone;
    }
  }

  Future<void> _loadSettings() async {
    final storage = ref.read(localStorageProvider);
    final notif = await storage.isNotificationsEnabled();
    if (mounted) setState(() => _notificationsEnabled = notif);
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery, maxWidth: 512, maxHeight: 512);
    if (image != null) {
      try {
        final api = ref.read(apiClientProvider);
        final formData = FormData.fromMap({
          'profileImage': await MultipartFile.fromFile(image.path, filename: 'profile.jpg'),
        });
        await api.upload('/user/profile/image', data: formData);
        ref.invalidate(_profileProvider);
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تحديث الصورة')));
      } catch (e) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('فشل في رفع الصورة: $e')));
      }
    }
  }

  Future<void> _saveProfile() async {
    setState(() => _isSaving = true);
    try {
      final api = ref.read(apiClientProvider);
      await api.put('/user/profile', data: {
        'fullName': _nameController.text,
        'email': _emailController.text.isNotEmpty ? _emailController.text : null,
        'address': _addressController.text.isNotEmpty ? _addressController.text : null,
      });
      ref.invalidate(_profileProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم حفظ التغييرات')));
        setState(() => _isEditing = false);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('فشل في الحفظ: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _changePassword() async {
    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('كلمة المرور غير متطابقة')));
      return;
    }
    setState(() => _isSaving = true);
    try {
      final api = ref.read(apiClientProvider);
      await api.put('/user/change-password', data: {
        'oldPassword': _oldPasswordController.text,
        'newPassword': _newPasswordController.text,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تغيير كلمة المرور')));
        setState(() {
          _showChangePassword = false;
          _oldPasswordController.clear();
          _newPasswordController.clear();
          _confirmPasswordController.clear();
        });
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('فشل في تغيير كلمة المرور: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(authProvider.notifier).logout();
      if (mounted) Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = ref.watch(authProvider).user;
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('حسابي'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.close : Icons.edit),
            onPressed: () => setState(() => _isEditing = !_isEditing),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(theme, user),
            SizedBox(height: 24.h),
            _buildSectionTitle(theme, 'المعلومات الشخصية'),
            SizedBox(height: 8.h),
            _buildPersonalInfoSection(theme),
            SizedBox(height: 24.h),
            _buildSectionTitle(theme, 'الإحصائيات'),
            SizedBox(height: 8.h),
            _buildStatsSection(theme),
            SizedBox(height: 24.h),
            _buildSectionTitle(theme, 'الأمان'),
            SizedBox(height: 8.h),
            _buildSecuritySection(theme),
            SizedBox(height: 24.h),
            _buildSectionTitle(theme, 'الإعدادات'),
            SizedBox(height: 8.h),
            _buildSettingsSection(theme, isDark),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout),
                label: const Text('تسجيل الخروج'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: theme.colorScheme.error,
                  side: BorderSide(color: theme.colorScheme.error),
                ),
              ),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(ThemeData theme, User? user) {
    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: _isEditing ? _pickImage : null,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 48.r,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  backgroundImage: user?.profileImage != null ? NetworkImage(user!.profileImage!) : null,
                  child: user?.profileImage == null
                      ? Icon(Icons.person, size: 48.sp, color: theme.colorScheme.onPrimaryContainer)
                      : null,
                ),
                if (_isEditing)
                  Positioned(
                    bottom: 0, right: 0,
                    child: Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.camera_alt, size: 16.sp, color: theme.colorScheme.onPrimary),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          if (!_isEditing) ...[
            Text(user?.fullName ?? '---', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            SizedBox(height: 4.h),
            Text(user?.phone ?? '---', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            if (user?.email != null && user!.email!.isNotEmpty)
              Text(user.email!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(title, style: theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
      color: theme.colorScheme.primary,
    ));
  }

  Widget _buildPersonalInfoSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            _buildEditableField(
              theme,
              controller: _nameController,
              label: 'الاسم الكامل',
              icon: Icons.person,
              enabled: _isEditing,
            ),
            SizedBox(height: 12.h),
            _buildEditableField(
              theme,
              controller: _phoneController,
              label: 'رقم الهاتف',
              icon: Icons.phone,
              enabled: false,
            ),
            SizedBox(height: 12.h),
            _buildEditableField(
              theme,
              controller: _emailController,
              label: 'البريد الإلكتروني',
              icon: Icons.email,
              enabled: _isEditing,
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 12.h),
            _buildEditableField(
              theme,
              controller: _addressController,
              label: 'العنوان',
              icon: Icons.location_on,
              enabled: _isEditing,
            ),
            if (_isEditing) ...[
              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveProfile,
                  child: _isSaving
                      ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.onPrimary))
                      : const Text('حفظ التغييرات'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEditableField(
    ThemeData theme, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool enabled,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: enabled
            ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.1),
      ),
    );
  }

  Widget _buildStatsSection(ThemeData theme) {
    final statsAsync = ref.watch(customerOrderStatsProvider);
    final stats = statsAsync.valueOrNull;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            _buildStatItem(theme, 'إجمالي الطلبات', '${stats?.totalOrders ?? 0}', Icons.receipt),
            _buildDivider(theme),
            _buildStatItem(theme, 'التقييم', stats?.averageRating?.toStringAsFixed(1) ?? '---', Icons.star),
            _buildDivider(theme),
            _buildStatItem(theme, 'مكتملة', '${stats?.rating ?? 0}', Icons.check_circle),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(ThemeData theme, String label, String value, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 24.sp),
          SizedBox(height: 4.h),
          Text(value, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          Text(label, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildDivider(ThemeData theme) {
    return Container(width: 1, height: 40.h, color: theme.colorScheme.outlineVariant);
  }

  Widget _buildSecuritySection(ThemeData theme) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.lock, color: theme.colorScheme.primary),
            title: const Text('تغيير كلمة المرور'),
            trailing: Icon(Icons.chevron_left),
            onTap: () => setState(() => _showChangePassword = !_showChangePassword),
          ),
          if (_showChangePassword)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w),
              child: Column(
                children: [
                  TextFormField(
                    controller: _oldPasswordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'كلمة المرور الحالية',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  TextFormField(
                    controller: _newPasswordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'كلمة المرور الجديدة',
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'تأكيد كلمة المرور الجديدة',
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isSaving ? null : _changePassword,
                      child: _isSaving
                          ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('تأكيد'),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(ThemeData theme, bool isDark) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.language, color: theme.colorScheme.primary),
            title: const Text('اللغة'),
            subtitle: const Text('العربية'),
            trailing: const Text('عربي', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
          Divider(height: 1, indent: 16.w, endIndent: 16.w),
          SwitchListTile(
            secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: theme.colorScheme.primary),
            title: const Text('الوضع الليلي'),
            value: isDark,
            onChanged: (_) => ref.read(themeProvider.notifier).toggleTheme(),
          ),
          Divider(height: 1, indent: 16.w, endIndent: 16.w),
          SwitchListTile(
            secondary: Icon(Icons.notifications, color: theme.colorScheme.primary),
            title: const Text('الإشعارات'),
            value: _notificationsEnabled,
            onChanged: (v) async {
              setState(() => _notificationsEnabled = v);
              final storage = ref.read(localStorageProvider);
              await storage.setNotificationsEnabled(v);
            },
          ),
          Divider(height: 1, indent: 16.w, endIndent: 16.w),
          ListTile(
            leading: Icon(Icons.report, color: theme.colorScheme.error),
            title: const Text('الشكاوى'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.customerComplaints),
          ),
        ],
      ),
    );
  }
}
