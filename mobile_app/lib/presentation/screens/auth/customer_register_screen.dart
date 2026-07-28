import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import '../../providers/auth_provider.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/image_picker_widget.dart';
import '../../shared/widgets/loading_button.dart';
import '../../../core/config/routes/app_routes.dart';

class CustomerRegisterScreen extends ConsumerStatefulWidget {
  const CustomerRegisterScreen({super.key});

  @override
  ConsumerState<CustomerRegisterScreen> createState() =>
      _CustomerRegisterScreenState();
}

class _CustomerRegisterScreenState
    extends ConsumerState<CustomerRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  final _fullNameController = TextEditingController();
  final _nationalIdController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();

  File? _nationalIdImage;
  File? _profileImage;
  double? _latitude;
  double? _longitude;
  bool _isLocating = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _nationalIdController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _detectLocation() async {
    setState(() => _isLocating = true);
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        final result = await Geolocator.requestPermission();
        if (result == LocationPermission.denied) return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
      });
      try {
        final places = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (places.isNotEmpty) {
          final place = places.first;
          final addr = [
            place.street,
            place.subLocality,
            place.locality,
            place.administrativeArea,
          ].where((e) => e != null && e.isNotEmpty).join(', ');
          if (addr.isNotEmpty) {
            _addressController.text = addr;
          }
        }
      } catch (_) {}
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل تحديد الموقع: $e')),
        );
      }
    } finally {
      setState(() => _isLocating = false);
    }
  }

  void _nextStep() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _currentStep++);
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authProvider.notifier).registerCustomer(
          fullName: _fullNameController.text.trim(),
          phone: _phoneController.text.trim(),
          password: _passwordController.text,
          nationalId: _nationalIdController.text.trim(),
          nationalIdImage: _nationalIdImage?.path,
          profileImage: _profileImage?.path,
          address: _addressController.text.trim(),
          latitude: _latitude,
          longitude: _longitude,
        );

    if (mounted) {
      final state = ref.read(authProvider);
      if (state.isAuthenticated) {
        _showSuccessDialog();
      } else if (state.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.error!),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
        ref.read(authProvider.notifier).clearError();
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 56.sp,
        ),
        title: Text(
          'تم إنشاء الحساب',
          textAlign: TextAlign.center,
        ),
        content: Text(
          'تم إنشاء حسابك بنجاح! يمكنك الآن تسجيل الدخول.',
          textAlign: TextAlign.center,
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
            child: Text('تسجيل الدخول'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إنشاء حساب عميل',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _StepIndicator(
                      currentStep: _currentStep,
                      totalSteps: 3,
                      labels: ['المعلومات', 'العنوان', 'الصورة'],
                    ),
                    SizedBox(height: 24.h),
                    _buildStepContent(colorScheme),
                  ],
                ),
              ),
            ),
            _buildBottomNavigation(colorScheme, authState.isLoading),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent(ColorScheme colorScheme) {
    switch (_currentStep) {
      case 0:
        return _buildStep1(colorScheme);
      case 1:
        return _buildStep2(colorScheme);
      case 2:
        return _buildStep3(colorScheme);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'الاسم الكامل',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          controller: _fullNameController,
          hintText: 'الاسم الأول والاسم الأخير',
          prefixIcon: Icon(Icons.person_outline, color: colorScheme.onSurfaceVariant),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'يرجى إدخال الاسم';
            if (v.trim().length < 3) return 'الاسم قصير جداً';
            return null;
          },
        ),
        SizedBox(height: 20.h),
        Text(
          'رقم الهوية',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          controller: _nationalIdController,
          hintText: 'رقم الهوية الوطنية',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.badge_outlined, color: colorScheme.onSurfaceVariant),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'يرجى إدخال رقم الهوية';
            if (v.trim().length < 9) return 'رقم الهوية غير صحيح';
            return null;
          },
        ),
        SizedBox(height: 20.h),
        Text(
          'صورة الهوية',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        ImagePickerWidget(
          currentImage: _nationalIdImage != null
              ? File(_nationalIdImage!.path).readAsBytesSync()
              : null,
          onImagePicked: (file) => setState(() => _nationalIdImage = file),
          label: 'إضافة صورة الهوية',
          height: 140,
        ),
      ],
    );
  }

  Widget _buildStep2(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'رقم الهاتف',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          controller: _phoneController,
          hintText: '59XXXXXXX',
          keyboardType: TextInputType.phone,
          prefixIcon:
              Icon(Icons.phone, color: colorScheme.onSurfaceVariant),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'يرجى إدخال رقم الهاتف';
            if (v.trim().length < 9) return 'رقم الهاتف غير صحيح';
            return null;
          },
        ),
        SizedBox(height: 20.h),
        Text(
          'العنوان',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          controller: _addressController,
          hintText: 'العنوان بالتفصيل',
          prefixIcon: Icon(Icons.location_on_outlined, color: colorScheme.onSurfaceVariant),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'يرجى إدخال العنوان';
            return null;
          },
        ),
        SizedBox(height: 12.h),
        OutlinedButton.icon(
          onPressed: _isLocating ? null : _detectLocation,
          icon: _isLocating
              ? SizedBox(
                  width: 18.w,
                  height: 18.h,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(Icons.my_location, color: colorScheme.primary),
          label: Text(
            _latitude != null
                ? 'تم تحديد الموقع'
                : 'تحديد الموقع الحالي',
          ),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 12.h),
          ),
        ),
        if (_latitude != null) ...[
          SizedBox(height: 8.h),
          Text(
            '($_latitude, $_longitude)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.sp,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStep3(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'الصورة الشخصية',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        ImagePickerWidget(
          currentImage: _profileImage != null
              ? File(_profileImage!.path).readAsBytesSync()
              : null,
          onImagePicked: (file) => setState(() => _profileImage = file),
          label: 'إضافة صورة شخصية',
          height: 180,
        ),
        SizedBox(height: 20.h),
        Text(
          'كلمة المرور',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          controller: _passwordController,
          hintText: 'كلمة مرور قوية',
          obscureText: true,
          prefixIcon: Icon(Icons.lock_outline, color: colorScheme.onSurfaceVariant),
          validator: (v) {
            if (v == null || v.isEmpty) return 'يرجى إدخال كلمة المرور';
            if (v.length < 6) return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildBottomNavigation(ColorScheme colorScheme, bool isLoading) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: isLoading ? null : _previousStep,
                  child: Text('السابق'),
                ),
              ),
            if (_currentStep > 0) SizedBox(width: 12.w),
            Expanded(
              flex: _currentStep > 0 ? 1 : 1,
              child: _currentStep < 2
                  ? FilledButton(
                      onPressed: isLoading ? null : _nextStep,
                      child: Text('التالي'),
                    )
                  : LoadingButton(
                      isLoading: isLoading,
                      onPressed: _register,
                      label: 'إنشاء حساب',
                      icon: Icons.person_add,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final List<String> labels;

  const _StepIndicator({
    required this.currentStep,
    required this.totalSteps,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: List.generate(totalSteps, (index) {
        final isActive = index <= currentStep;
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  if (index > 0)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: isActive
                            ? colorScheme.primary
                            : colorScheme.outlineVariant,
                      ),
                    ),
                  Container(
                    width: 28.w,
                    height: 28.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive
                          ? colorScheme.primary
                          : colorScheme.surfaceContainerHighest,
                    ),
                    child: Center(
                      child: isActive
                          ? Icon(Icons.check, size: 16.sp, color: colorScheme.onPrimary)
                          : Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                    ),
                  ),
                  if (index < totalSteps - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: isActive
                            ? colorScheme.primary
                            : colorScheme.outlineVariant,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 6.h),
              Text(
                labels[index],
                style: TextStyle(
                  fontSize: 11.sp,
                  color: isActive
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
