import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color _getColor() {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'accepted':
        return Colors.blue;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.grey;
      case 'active':
        return Colors.green;
      case 'frozen':
        return Colors.blueGrey;
      case 'offline':
        return Colors.grey;
      case 'in_delivery':
        return Colors.amber;
      case 'picked_up':
        return Colors.indigo;
      case 'on_the_way_to_pickup':
        return Colors.lightBlue;
      default:
        return Colors.grey;
    }
  }

  String _getLabel() {
    switch (status) {
      case 'pending':
        return 'قيد الانتظار';
      case 'accepted':
        return 'مقبول';
      case 'approved':
        return 'موافق عليه';
      case 'rejected':
        return 'مرفوض';
      case 'delivered':
        return 'تم التوصيل';
      case 'cancelled':
        return 'ملغي';
      case 'active':
        return 'نشط';
      case 'frozen':
        return 'مجمّد';
      case 'offline':
        return 'غير متصل';
      case 'in_delivery':
        return 'قيد التوصيل';
      case 'picked_up':
        return 'تم الاستلام';
      case 'on_the_way_to_pickup':
        return 'في الطريق';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        _getLabel(),
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
