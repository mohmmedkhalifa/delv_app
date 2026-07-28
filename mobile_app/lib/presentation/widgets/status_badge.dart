import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/helpers.dart';

class StatusBadge extends StatelessWidget {
  final String? status;
  final double fontSize;

  const StatusBadge({super.key, this.status, this.fontSize = 12});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final orderStatus = Helpers.orderStatusFromString(status);
    final label = Helpers.translateOrderStatus(orderStatus);
    final (Color bg, Color fg) = _statusColors(theme, orderStatus);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: fontSize.sp,
          fontWeight: FontWeight.w600,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  (Color, Color) _statusColors(ThemeData theme, OrderStatus s) {
    switch (s) {
      case OrderStatus.pending:
      case OrderStatus.searching:
        return (const Color(0xFFFFF3E0), const Color(0xFFE65100));
      case OrderStatus.accepted:
      case OrderStatus.pickedUp:
        return (const Color(0xFFE3F2FD), const Color(0xFF1565C0));
      case OrderStatus.delivered:
      case OrderStatus.completed:
        return (const Color(0xFFE8F5E9), const Color(0xFF2E7D32));
      case OrderStatus.cancelled:
        return (const Color(0xFFFFEBEE), const Color(0xFFC62828));
    }
  }
}

class ComplaintStatusBadge extends StatelessWidget {
  final String? status;
  final double fontSize;

  const ComplaintStatusBadge({super.key, this.status, this.fontSize = 12});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    ComplaintStatus s;
    String label;
    Color bg, fg;
    switch (status) {
      case 'resolved':
        s = ComplaintStatus.resolved;
        label = Helpers.translateComplaintStatus(s);
        bg = const Color(0xFFE8F5E9);
        fg = const Color(0xFF2E7D32);
      case 'rejected':
        s = ComplaintStatus.rejected;
        label = Helpers.translateComplaintStatus(s);
        bg = const Color(0xFFFFEBEE);
        fg = const Color(0xFFC62828);
      case 'underReview':
        s = ComplaintStatus.underReview;
        label = Helpers.translateComplaintStatus(s);
        bg = const Color(0xFFE3F2FD);
        fg = const Color(0xFF1565C0);
      default:
        s = ComplaintStatus.pending;
        label = Helpers.translateComplaintStatus(s);
        bg = const Color(0xFFFFF3E0);
        fg = const Color(0xFFE65100);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: fontSize.sp,
          fontWeight: FontWeight.w600,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }
}
