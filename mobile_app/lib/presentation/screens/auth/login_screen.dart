import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../providers/auth_provider.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/loading_button.dart';
import '../../shared/widgets/loading_overlay.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../core/network/api_client.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String _userType = 'customer';
  bool? _isServerConnected;
  Timer? _connectionTimer;

  @override
  void initState() {
    super.initState();
    _checkConnection();
    _connectionTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _checkConnection();
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _connectionTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkConnection() async {
    final client = ref.read(apiClientProvider);
    final connected = await client.checkConnection();
    if (mounted) {
      setState(() => _isServerConnected = connected);
    }
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    ref.read(authProvider.notifier).login(
          _phoneController.text.trim(),
          _passwordController.text,
          _userType,
        );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (prev, next) {
      if (next.isAuthenticated && !next.isLoading) {
        if (next.userType == 'captain') {
          Navigator.pushReplacementNamed(context, AppRoutes.captainHome);
        } else {
          if (next.userType == 'administrator' && mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('مرحباً أيها المسؤول')),
            );
          }
          Navigator.pushReplacementNamed(context, AppRoutes.customerHome);
        }
      }
      if (next.error != null && !next.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: colorScheme.error,
          ),
        );
        ref.read(authProvider.notifier).clearError();
      }
    });

    return Scaffold(
      body: LoadingOverlay(
        isLoading: authState.isLoading,
        message: 'جارٍ تسجيل الدخول...',
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 40.h),
                  Icon(
                    Icons.delivery_dining,
                    size: 72.sp,
                    color: colorScheme.primary,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'مرحباً بك',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    'سجّل الدخول للمتابعة',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  _ConnectionIndicator(
                    isConnected: _isServerConnected,
                    onRetry: _checkConnection,
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: _UserTypeToggle(
                          label: 'عميل',
                          isSelected: _userType == 'customer',
                          onTap: () => setState(() => _userType = 'customer'),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: _UserTypeToggle(
                          label: 'كابتن',
                          isSelected: _userType == 'captain',
                          onTap: () => setState(() => _userType = 'captain'),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: _UserTypeToggle(
                          label: 'مسؤول',
                          isSelected: _userType == 'administrator',
                          onTap: () =>
                              setState(() => _userType = 'administrator'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  CustomTextField(
                    controller: _phoneController,
                    labelText: 'رقم الهاتف',
                    hintText: '059XXXXXXXX',
                    prefixIcon: Icon(
                      Icons.phone,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'يرجى إدخال رقم الهاتف';
                      }
                      if (v.trim().length < 9) {
                        return 'رقم الهاتف غير صحيح';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: _passwordController,
                    labelText: 'كلمة المرور',
                    obscureText: _obscurePassword,
                    prefixIcon: Icon(
                      Icons.lock_outline,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'يرجى إدخال كلمة المرور';
                      }
                      if (v.length < 6) {
                        return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8.h),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () {},
                      child: Text('نسيت كلمة المرور؟'),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  LoadingButton(
                    isLoading: authState.isLoading,
                    onPressed: _login,
                    label: 'تسجيل الدخول',
                    icon: Icons.login,
                  ),
                  SizedBox(height: 24.h),
                  if (_userType != 'administrator')
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'ليس لديك حساب؟',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        TextButton(
                          onPressed: () {
                            if (_userType == 'captain') {
                              Navigator.pushNamed(
                                  context, AppRoutes.captainRegister);
                            } else {
                              Navigator.pushNamed(
                                  context, AppRoutes.customerRegister);
                            }
                          },
                          child: Text(
                            _userType == 'captain'
                                ? 'إنشاء حساب كابتن'
                                : 'إنشاء حساب عميل',
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 12.h),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        const types = [
                          'customer',
                          'captain',
                          'administrator'
                        ];
                        final index =
                            types.indexOf(_userType);
                        _userType = types[(index + 1) % types.length];
                      });
                    },
                    icon: Icon(
                      _userType == 'customer'
                          ? Icons.person
                          : _userType == 'captain'
                              ? Icons.motorcycle
                              : Icons.admin_panel_settings,
                      size: 18.sp,
                    ),
                    label: Text(
                      _userType == 'customer'
                          ? 'تسجيل دخول كابتن'
                          : _userType == 'captain'
                              ? 'تسجيل دخول مسؤول'
                              : 'تسجيل دخول عميل',
                    ),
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

class _ConnectionIndicator extends StatelessWidget {
  final bool? isConnected;
  final VoidCallback? onRetry;

  const _ConnectionIndicator({this.isConnected, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final showRetry = isConnected == false || isConnected == null;
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: isConnected == null
              ? colorScheme.surfaceContainerHighest
              : isConnected!
                  ? Colors.green.withValues(alpha: 0.15)
                  : Colors.red.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8.w,
              height: 8.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isConnected == null
                    ? colorScheme.onSurfaceVariant
                    : isConnected!
                        ? Colors.green
                        : Colors.red,
              ),
            ),
            SizedBox(width: 6.w),
            Text(
              isConnected == null
                  ? 'جاري الاتصال...'
                  : isConnected!
                      ? 'متصل بالخادم'
                      : 'غير متصل بالخادم',
              style: TextStyle(
                fontSize: 11.sp,
                color: isConnected == null
                    ? colorScheme.onSurfaceVariant
                    : isConnected!
                        ? Colors.green.shade700
                        : Colors.red.shade700,
              ),
            ),
            if (showRetry && onRetry != null) ...[
              SizedBox(width: 4.w),
              GestureDetector(
                onTap: onRetry,
                child: Icon(
                  Icons.refresh,
                  size: 16.sp,
                  color: isConnected == null
                      ? colorScheme.onSurfaceVariant
                      : Colors.red.shade700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _UserTypeToggle extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _UserTypeToggle({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outline.withValues(alpha: 0.5),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
