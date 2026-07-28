import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/config/app_config.dart';

final _createOrderApiProvider = Provider<ApiClient>((ref) => ref.watch(apiClientProvider));

class CreateOrderScreen extends ConsumerStatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  ConsumerState<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends ConsumerState<CreateOrderScreen> {
  int _currentStep = 0;
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();
  late final PageController _pageController;

  final _pickupController = TextEditingController();
  final _deliveryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _weightController = TextEditingController();
  final _valueController = TextEditingController();
  final _pickupInstructionsController = TextEditingController();
  final _deliveryInstructionsController = TextEditingController();
  final _notesController = TextEditingController();

  LatLng? _pickupLatLng;
  LatLng? _deliveryLatLng;
  bool _isSelectingPickup = false;
  bool _isSelectingDelivery = false;
  bool _isLocating = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _pickupController.dispose();
    _deliveryController.dispose();
    _descriptionController.dispose();
    _weightController.dispose();
    _valueController.dispose();
    _pickupInstructionsController.dispose();
    _deliveryInstructionsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _validateStep() {
    switch (_currentStep) {
      case 0:
        if (_pickupController.text.trim().isEmpty) {
          _showError('يرجى إدخال عنوان الاستلام');
          return false;
        }
        return true;
      case 1:
        if (_deliveryController.text.trim().isEmpty) {
          _showError('يرجى إدخال عنوان التوصيل');
          return false;
        }
        return true;
      case 2:
        if (_descriptionController.text.trim().isEmpty) {
          _showError('يرجى إدخال وصف الطرد');
          return false;
        }
        if (_weightController.text.trim().isEmpty) {
          _showError('يرجى إدخال وزن الطرد');
          return false;
        }
        if (double.tryParse(_weightController.text) == null || double.parse(_weightController.text) <= 0) {
          _showError('الوزن يجب أن يكون رقماً أكبر من صفر');
          return false;
        }
        if (_valueController.text.trim().isEmpty) {
          _showError('يرجى إدخال قيمة الطرد');
          return false;
        }
        if (double.tryParse(_valueController.text) == null || double.parse(_valueController.text) <= 0) {
          _showError('القيمة يجب أن تكون رقماً أكبر من صفر');
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Theme.of(context).colorScheme.error),
    );
  }

  void _nextStep() {
    if (!_validateStep()) return;
    if (_currentStep < 3) {
      final next = _currentStep + 1;
      _pageController.animateToPage(next, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      setState(() => _currentStep = next);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      final prev = _currentStep - 1;
      _pageController.animateToPage(prev, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      setState(() => _currentStep = prev);
    }
  }

  Future<void> _detectCurrentLocation() async {
    setState(() => _isLocating = true);
    try {
      final permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        _showError('يرجى السماح بتحديد الموقع');
        return;
      }
      final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      setState(() {
        if (_isSelectingPickup) {
          _pickupLatLng = LatLng(pos.latitude, pos.longitude);
        } else if (_isSelectingDelivery) {
          _deliveryLatLng = LatLng(pos.latitude, pos.longitude);
        }
      });
    } catch (e) {
      _showError('فشل في تحديد الموقع: $e');
    } finally {
      setState(() => _isLocating = false);
    }
  }

  Future<void> _confirmOrder() async {
    if (!_validateStep()) return;
    setState(() => _isLoading = true);
    try {
      final api = ref.read(_createOrderApiProvider);
      await api.post('/orders', data: {
        if (_pickupLatLng != null) 'pickupLatitude': _pickupLatLng!.latitude,
        if (_pickupLatLng != null) 'pickupLongitude': _pickupLatLng!.longitude,
        'pickupAddress': _pickupController.text,
        if (_deliveryLatLng != null) 'deliveryLatitude': _deliveryLatLng!.latitude,
        if (_deliveryLatLng != null) 'deliveryLongitude': _deliveryLatLng!.longitude,
        'deliveryAddress': _deliveryController.text,
        'itemDescription': _descriptionController.text,
        'itemWeight': double.parse(_weightController.text),
        'itemValue': double.parse(_valueController.text),
        'pickupInstructions': _pickupInstructionsController.text.isNotEmpty ? _pickupInstructionsController.text : null,
        'deliveryInstructions': _deliveryInstructionsController.text.isNotEmpty ? _deliveryInstructionsController.text : null,
        'notes': _notesController.text.isNotEmpty ? _notesController.text : null,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم إنشاء الطلب بنجاح')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      _showError('فشل في إنشاء الطلب: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('طلب جديد')),
      body: Column(
        children: [
          _buildStepper(theme),
          Expanded(
            child: Form(
              key: _formKey,
              child: PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentStep = i),
                children: [
                  _buildPickupStep(theme),
                  _buildDeliveryStep(theme),
                  _buildItemDetailsStep(theme),
                  _buildReviewStep(theme),
                ],
              ),
            ),
          ),
          _buildBottomNav(theme),
        ],
      ),
    );
  }

  Widget _buildStepper(ThemeData theme) {
    final steps = ['الاستلام', 'التوصيل', 'التفاصيل', 'المراجعة'];
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      child: Row(
        children: List.generate(steps.length, (i) {
          final isActive = i == _currentStep;
          final isDone = i < _currentStep;
          return Expanded(
            child: Row(
              children: [
                if (i > 0) Expanded(child: Container(height: 2, color: isDone ? theme.colorScheme.primary : theme.colorScheme.outlineVariant)),
                Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDone ? theme.colorScheme.primary : (isActive ? theme.colorScheme.primaryContainer : theme.colorScheme.surfaceContainerHighest),
                  ),
                  child: Center(
                    child: isDone
                        ? Icon(Icons.check, size: 16.sp, color: theme.colorScheme.onPrimary)
                        : Text('${i + 1}', style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: isActive ? theme.colorScheme.onPrimaryContainer : theme.colorScheme.onSurfaceVariant,
                          )),
                  ),
                ),
                if (i < steps.length - 1) Expanded(child: Container(height: 2, color: isDone ? theme.colorScheme.primary : theme.colorScheme.outlineVariant)),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMapPicker({
    required LatLng? selected,
    required ValueChanged<LatLng> onTap,
    String? hint,
  }) {
    return Container(
      height: 300.h,
      margin: EdgeInsets.only(top: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: selected ?? const LatLng(31.5, 34.75),
              initialZoom: 13,
              onTap: (tapPos, latLng) => onTap(latLng),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.delv.app',
              ),
              if (selected != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: selected,
                      width: 40.w,
                      height: 40.h,
                      child: Icon(Icons.location_on, size: 40.sp, color: Theme.of(context).colorScheme.error),
                    ),
                  ],
                ),
            ],
          ),
          if (hint != null)
            Positioned(
              top: 8.h,
              left: 8.w,
              right: 8.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(hint, style: Theme.of(context).textTheme.bodySmall),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPickupStep(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('موقع الاستلام', style: theme.textTheme.headlineSmall),
          SizedBox(height: 16.h),
          TextFormField(
            controller: _pickupController,
            decoration: const InputDecoration(
              labelText: 'عنوان الاستلام',
              hintText: 'أدخل عنوان الاستلام',
              prefixIcon: Icon(Icons.trip_origin),
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _isSelectingPickup = true;
                      _isSelectingDelivery = false;
                    });
                  },
                  icon: const Icon(Icons.map),
                  label: const Text('تحديد الموقع على الخريطة'),
                ),
              ),
              SizedBox(width: 12.w),
              IconButton.filled(
                onPressed: _isLocating ? null : _detectCurrentLocation,
                icon: _isLocating
                    ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.my_location),
                tooltip: 'موقعي الحالي',
              ),
            ],
          ),
          SizedBox(height: 8.h),
          if (_isSelectingPickup)
            _buildMapPicker(
              selected: _pickupLatLng,
              onTap: (latLng) => setState(() => _pickupLatLng = latLng),
              hint: 'اضغط على الخريطة لتحديد موقع الاستلام',
            ),
          if (_pickupLatLng != null && !_isSelectingPickup) ...[
            SizedBox(height: 8.h),
            Text(
              'الإحداثيات: ${_pickupLatLng?.latitude.toStringAsFixed(4)}, ${_pickupLatLng?.longitude.toStringAsFixed(4)}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDeliveryStep(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('موقع التوصيل', style: theme.textTheme.headlineSmall),
          SizedBox(height: 16.h),
          TextFormField(
            controller: _deliveryController,
            decoration: const InputDecoration(
              labelText: 'عنوان التوصيل',
              hintText: 'أدخل عنوان التوصيل',
              prefixIcon: Icon(Icons.location_on),
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _isSelectingDelivery = true;
                      _isSelectingPickup = false;
                    });
                  },
                  icon: const Icon(Icons.map),
                  label: const Text('تحديد الموقع على الخريطة'),
                ),
              ),
              SizedBox(width: 12.w),
              IconButton.filled(
                onPressed: _isLocating ? null : _detectCurrentLocation,
                icon: _isLocating
                    ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.my_location),
                tooltip: 'موقعي الحالي',
              ),
            ],
          ),
          SizedBox(height: 8.h),
          if (_isSelectingDelivery)
            _buildMapPicker(
              selected: _deliveryLatLng,
              onTap: (latLng) => setState(() => _deliveryLatLng = latLng),
              hint: 'اضغط على الخريطة لتحديد موقع التوصيل',
            ),
          if (_deliveryLatLng != null && !_isSelectingDelivery) ...[
            SizedBox(height: 8.h),
            Text(
              'الإحداثيات: ${_deliveryLatLng?.latitude.toStringAsFixed(4)}, ${_deliveryLatLng?.longitude.toStringAsFixed(4)}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildItemDetailsStep(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('تفاصيل الطرد', style: theme.textTheme.headlineSmall),
          SizedBox(height: 16.h),
          TextFormField(
            controller: _descriptionController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'وصف الطرد',
              hintText: 'أدخل وصفاً للطرد (مثال: ملابس، إلكترونيات، ...)',
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _weightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'الوزن (كغم)',
              hintText: 'أدخل وزن الطرد',
              prefixIcon: Icon(Icons.monitor_weight),
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _valueController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'القيمة (${AppConfig.currency})',
              hintText: 'أدخل قيمة الطرد',
              prefixIcon: const Icon(Icons.payments),
            ),
          ),
          SizedBox(height: 16.h),
          Text('تعليمات إضافية (اختياري)', style: theme.textTheme.titleMedium),
          SizedBox(height: 8.h),
          TextFormField(
            controller: _pickupInstructionsController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'تعليمات الاستلام',
              hintText: 'تعليمات للكابتن عند الاستلام',
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _deliveryInstructionsController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'تعليمات التوصيل',
              hintText: 'تعليمات للكابتن عند التوصيل',
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _notesController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'ملاحظات',
              hintText: 'أي ملاحظات إضافية',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewStep(ThemeData theme) {
    final dist = _calculateDistance();
    final fee = _calculateFee(dist);

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('مراجعة الطلب', style: theme.textTheme.headlineSmall),
          SizedBox(height: 16.h),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ReviewRow(label: 'عنوان الاستلام', value: _pickupController.text),
                  Divider(height: 16.h),
                  _ReviewRow(label: 'عنوان التوصيل', value: _deliveryController.text),
                  Divider(height: 16.h),
                  _ReviewRow(label: 'وصف الطرد', value: _descriptionController.text),
                  Divider(height: 16.h),
                  _ReviewRow(label: 'الوزن', value: '${_weightController.text} كغم'),
                  Divider(height: 16.h),
                  _ReviewRow(label: 'القيمة', value: Helpers.formatCurrency(double.parse(_valueController.text))),
                  if (_pickupInstructionsController.text.isNotEmpty) ...[
                    Divider(height: 16.h),
                    _ReviewRow(label: 'تعليمات الاستلام', value: _pickupInstructionsController.text),
                  ],
                  if (_deliveryInstructionsController.text.isNotEmpty) ...[
                    Divider(height: 16.h),
                    _ReviewRow(label: 'تعليمات التوصيل', value: _deliveryInstructionsController.text),
                  ],
                  if (_notesController.text.isNotEmpty) ...[
                    Divider(height: 16.h),
                    _ReviewRow(label: 'ملاحظات', value: _notesController.text),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.straighten, color: theme.colorScheme.primary),
                      SizedBox(width: 8.w),
                      Text('المسافة التقريبية', style: theme.textTheme.bodyLarge),
                      const Spacer(),
                      Text(Helpers.formatDistance(dist), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(Icons.monetization_on, color: theme.colorScheme.secondary),
                      SizedBox(width: 8.w),
                      Text('رسوم التوصيل', style: theme.textTheme.bodyLarge),
                      const Spacer(),
                      Text(Helpers.formatCurrency(fee), style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.secondary,
                      )),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  if (_pickupLatLng != null && _deliveryLatLng != null)
                    Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: FlutterMap(
                        options: MapOptions(
                          initialCenter: LatLng(
                            (_pickupLatLng!.latitude + _deliveryLatLng!.latitude) / 2,
                            (_pickupLatLng!.longitude + _deliveryLatLng!.longitude) / 2,
                          ),
                          initialZoom: 12,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.delv.app',
                          ),
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: _pickupLatLng!,
                                width: 40.w, height: 40.h,
                                child: const Icon(Icons.trip_origin, size: 32, color: Colors.green),
                              ),
                              Marker(
                                point: _deliveryLatLng!,
                                width: 40.w, height: 40.h,
                                child: const Icon(Icons.location_on, size: 32, color: Colors.red),
                              ),
                            ],
                          ),
                          PolylineLayer(
                            polylines: [
                              Polyline(
                                points: [_pickupLatLng!, _deliveryLatLng!],
                                color: theme.colorScheme.primary,
                                strokeWidth: 3,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(ThemeData theme) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _prevStep,
                child: const Text('السابق'),
              ),
            ),
          if (_currentStep > 0) SizedBox(width: 12.w),
          Expanded(
            flex: _currentStep == 3 ? 2 : 1,
            child: ElevatedButton(
              onPressed: _isLoading ? null : (_currentStep == 3 ? _confirmOrder : _nextStep),
              child: _isLoading
                  ? SizedBox(width: 20.w, height: 20.h, child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.onPrimary))
                  : Text(_currentStep == 3 ? 'تأكيد الطلب' : 'التالي'),
            ),
          ),
        ],
      ),
    );
  }

  double _calculateDistance() {
    if (_pickupLatLng == null || _deliveryLatLng == null) return 0;
    final distance = Distance();
    return distance(_pickupLatLng!, _deliveryLatLng!);
  }

  double _calculateFee(double distanceMeters) {
    const baseFee = 10.0;
    const perKm = 2.5;
    final km = distanceMeters / 1000;
    return baseFee + (km * perKm);
  }
}

class _ReviewRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReviewRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        SizedBox(height: 2.h),
        Text(value, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
