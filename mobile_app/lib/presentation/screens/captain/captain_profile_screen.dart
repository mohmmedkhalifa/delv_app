import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/captain_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../shared/widgets/bottom_nav_bar.dart';

class CaptainProfileScreen extends ConsumerStatefulWidget {
  const CaptainProfileScreen({super.key});

  @override
  ConsumerState<CaptainProfileScreen> createState() => _CaptainProfileScreenState();
}

class _CaptainProfileScreenState extends ConsumerState<CaptainProfileScreen> {
  int _currentIndex = 4;
  bool _notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(captainProvider.notifier).getProfile();
      ref.read(captainProvider.notifier).getStats();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final captainState = ref.watch(captainProvider);
    final authState = ref.watch(authProvider);
    final captain = captainState.profile;
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الملف الشخصي',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: captainState.isLoading && captain == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                _buildProfileHeader(colorScheme, captain),
                SizedBox(height: 20.h),
                if (captain != null) _buildVehicleInfo(colorScheme, captain),
                if (captain != null) SizedBox(height: 16.h),
                _buildAccountStats(colorScheme, captain, captainState.stats),
                SizedBox(height: 20.h),
                _buildActionsSection(colorScheme),
                SizedBox(height: 20.h),
                _buildSettingsSection(colorScheme, isDark),
                SizedBox(height: 20.h),
                _buildLogoutButton(colorScheme),
                SizedBox(height: 16.h),
              ],
            ),
      bottomNavigationBar: CaptainBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          _handleNavigation(index);
        },
      ),
    );
  }

  Widget _buildProfileHeader(ColorScheme colorScheme, dynamic captain) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 48.r,
                  backgroundImage: captain?.profileImage != null
                      ? NetworkImage(captain!.profileImage!)
                      : null,
                  child: captain?.profileImage == null
                      ? Icon(Icons.person, size: 48.r, color: colorScheme.onPrimaryContainer)
                      : null,
                  backgroundColor: colorScheme.primaryContainer,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera_alt,
                      size: 16.r,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              captain?.fullName ?? '',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 4.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone, size: 14.r, color: colorScheme.onSurfaceVariant),
                SizedBox(width: 6.w),
                Text(
                  captain?.phone ?? '',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (captain?.email != null && captain!.email!.isNotEmpty) ...[
              SizedBox(height: 4.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email, size: 14.r, color: colorScheme.onSurfaceVariant),
                  SizedBox(width: 6.w),
                  Text(
                    captain.email!,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: colorScheme.onSurfaceVariant,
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

  Widget _buildVehicleInfo(ColorScheme colorScheme, dynamic captain) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.directions_car, color: colorScheme.primary, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  'معلومات المركبة',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.edit, size: 18.r, color: colorScheme.primary),
                  onPressed: () => _showEditVehicleDialog(captain),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            if (captain.vehicleImage != null)
              Container(
                height: 120.h,
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  image: DecorationImage(
                    image: NetworkImage(captain.vehicleImage!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            _buildInfoRow(colorScheme, 'نوع المركبة', captain.vehicleType ?? 'غير محدد'),
            SizedBox(height: 6.h),
            _buildInfoRow(colorScheme, 'الموديل', captain.vehicleModel ?? 'غير محدد'),
            SizedBox(height: 6.h),
            _buildInfoRow(colorScheme, 'رقم اللوحة', captain.vehiclePlate ?? 'غير محدد'),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountStats(ColorScheme colorScheme, dynamic captain, Map<String, dynamic>? stats) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إحصائيات الحساب',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(child: _buildStatItem(colorScheme, 'إجمالي الطلبات', '${captain?.totalOrders ?? 0}')),
                Container(height: 40.h, width: 1, color: colorScheme.outlineVariant),
                Expanded(child: _buildStatItem(colorScheme, 'المكتملة', '${captain?.completedOrders ?? 0}')),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(child: _buildStatItem(colorScheme, 'التقييم', '${(captain?.averageRating ?? 0.0).toStringAsFixed(1)}')),
                Container(height: 40.h, width: 1, color: colorScheme.outlineVariant),
                Expanded(child: _buildStatItem(colorScheme, 'الأرباح', '${stats?['totalEarnings'] ?? 0} شيكل')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(ColorScheme colorScheme, String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildActionsSection(ColorScheme colorScheme) {
    return Card(
      child: Column(
        children: [
          _buildActionTile(
            colorScheme,
            icon: Icons.lock_outline,
            title: 'تغيير كلمة المرور',
            onTap: () => _showChangePasswordDialog(),
          ),
          Divider(height: 1, color: colorScheme.outlineVariant, indent: 56.w),
          _buildActionTile(
            colorScheme,
            icon: Icons.report_problem_outlined,
            title: 'الشكاوى',
            onTap: () {
              Navigator.pushNamed(context, '/captain/complaints');
            },
          ),
          Divider(height: 1, color: colorScheme.outlineVariant, indent: 56.w),
          _buildActionTile(
            colorScheme,
            icon: Icons.bar_chart_outlined,
            title: 'إحصائيات التوصيل',
            onTap: () {
              Navigator.pushNamed(context, '/captain/earnings');
            },
          ),
          Divider(height: 1, color: colorScheme.outlineVariant, indent: 56.w),
          _buildActionTile(
            colorScheme,
            icon: Icons.subscriptions_outlined,
            title: 'سجل الاشتراكات',
            onTap: () {
              Navigator.pushNamed(context, '/captain/subscription');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    ColorScheme colorScheme, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: colorScheme.onSurfaceVariant, size: 22.r),
      title: Text(
        title,
        style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurface),
      ),
      trailing: Icon(Icons.chevron_left, color: colorScheme.onSurfaceVariant, size: 20.r),
      onTap: onTap,
    );
  }

  Widget _buildSettingsSection(ColorScheme colorScheme, bool isDark) {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: colorScheme.onSurfaceVariant,
              size: 22.r,
            ),
            title: Text(
              'الوضع الليلي',
              style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurface),
            ),
            value: isDark,
            onChanged: (_) {
              ref.read(themeProvider.notifier).toggleTheme();
            },
          ),
          Divider(height: 1, color: colorScheme.outlineVariant, indent: 56.w),
          SwitchListTile(
            secondary: Icon(
              Icons.notifications_outlined,
              color: colorScheme.onSurfaceVariant,
              size: 22.r,
            ),
            title: Text(
              'الإشعارات',
              style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurface),
            ),
            value: _notificationsEnabled,
            onChanged: (v) => setState(() => _notificationsEnabled = v),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(ColorScheme colorScheme) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: OutlinedButton.icon(
        onPressed: () => _showLogoutDialog(),
        icon: const Icon(Icons.logout),
        label: Text(
          'تسجيل الخروج',
          style: TextStyle(fontSize: 16.sp),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.error,
          side: BorderSide(color: colorScheme.error),
        ),
      ),
    );
  }

  Widget _buildInfoRow(ColorScheme colorScheme, String label, String value) {
    return Row(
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
    );
  }

  void _showEditVehicleDialog(dynamic captain) {
    final typeController = TextEditingController(text: captain?.vehicleType ?? '');
    final modelController = TextEditingController(text: captain?.vehicleModel ?? '');
    final plateController = TextEditingController(text: captain?.vehiclePlate ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'تعديل معلومات المركبة',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: typeController,
              decoration: InputDecoration(
                labelText: 'نوع المركبة',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: modelController,
              decoration: InputDecoration(
                labelText: 'الموديل',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: plateController,
              decoration: InputDecoration(
                labelText: 'رقم اللوحة',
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
              ref.read(captainProvider.notifier).updateProfile(
                vehicleType: typeController.text,
                vehicleModel: modelController.text,
                vehiclePlate: plateController.text,
              );
            },
            child: Text('حفظ', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog() {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'تغيير كلمة المرور',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: oldPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'كلمة المرور الحالية',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'كلمة المرور الجديدة',
                labelStyle: TextStyle(fontSize: 13.sp),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'تأكيد كلمة المرور الجديدة',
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
              if (newPasswordController.text != confirmPasswordController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('كلمة المرور غير متطابقة', style: TextStyle(fontSize: 14.sp)),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم تغيير كلمة المرور بنجاح', style: TextStyle(fontSize: 14.sp)),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text('حفظ', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'تسجيل الخروج',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'هل أنت متأكد من تسجيل الخروج؟',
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
              ref.read(authProvider.notifier).logout();
              Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
            },
            child: Text('تسجيل الخروج', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }

  void _handleNavigation(int index) {
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/captain/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/captain/incoming-orders');
        break;
      case 2:
        Navigator.pushNamed(context, '/captain/earnings');
        break;
      case 3:
        Navigator.pushNamed(context, '/notifications');
        break;
    }
  }
}
