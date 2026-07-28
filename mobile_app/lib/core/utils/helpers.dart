import 'package:intl/intl.dart';
import '../config/app_config.dart';
import '../constants/app_constants.dart';

class Helpers {
  // Date formatting
  static String formatDate(DateTime date, {String pattern = 'yyyy/MM/dd'}) {
    return DateFormat(pattern, 'ar').format(date);
  }

  static String formatDateTime(DateTime date,
      {String pattern = 'yyyy/MM/dd HH:mm'}) {
    return DateFormat(pattern, 'ar').format(date);
  }

  static String formatTime(DateTime date, {String pattern = 'HH:mm'}) {
    return DateFormat(pattern, 'ar').format(date);
  }

  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inSeconds < 60) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    if (diff.inDays < 7) return 'منذ ${diff.inDays} يوم';
    if (diff.inDays < 30) return 'منذ ${(diff.inDays / 7).floor()} أسبوع';
    if (diff.inDays < 365) return 'منذ ${(diff.inDays / 30).floor()} شهر';
    return 'منذ ${(diff.inDays / 365).floor()} سنة';
  }

  // Number formatting
  static String formatCurrency(double amount) {
    final format = NumberFormat('#,##0.00', 'ar');
    return '${format.format(amount)} ${AppConfig.currency}';
  }

  static String formatNumber(double number) {
    final format = NumberFormat('#,##0.00', 'ar');
    return format.format(number);
  }

  static String formatInteger(int number) {
    final format = NumberFormat('#,##0', 'ar');
    return format.format(number);
  }

  // Distance formatting
  static String formatDistance(double meters) {
    if (meters < 1000) {
      return '${meters.toStringAsFixed(0)} م';
    }
    final km = meters / 1000;
    return '${km.toStringAsFixed(1)} كم';
  }

  // Status translation
  static String translateOrderStatus(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'قيد الانتظار';
      case OrderStatus.searching:
        return 'جاري البحث عن كابتن';
      case OrderStatus.accepted:
        return 'تم القبول';
      case OrderStatus.pickedUp:
        return 'تم الاستلام';
      case OrderStatus.delivered:
        return 'تم التوصيل';
      case OrderStatus.cancelled:
        return 'ملغي';
      case OrderStatus.completed:
        return 'مكتمل';
    }
  }

  static String translateComplaintStatus(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.pending:
        return 'قيد المراجعة';
      case ComplaintStatus.underReview:
        return 'قيد المعالجة';
      case ComplaintStatus.resolved:
        return 'تم الحل';
      case ComplaintStatus.rejected:
        return 'مرفوض';
    }
  }

  static String translateSubscriptionStatus(SubscriptionStatus status) {
    switch (status) {
      case SubscriptionStatus.active:
        return 'نشط';
      case SubscriptionStatus.expired:
        return 'منتهي';
      case SubscriptionStatus.cancelled:
        return 'ملغي';
      case SubscriptionStatus.pending:
        return 'قيد الانتظار';
    }
  }

  static String translatePaymentMethod(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return 'نقداً';
      case PaymentMethod.card:
        return 'بطاقة ائتمان';
      case PaymentMethod.wallet:
        return 'محفظة';
    }
  }

  static String translateGender(Gender gender) {
    switch (gender) {
      case Gender.male:
        return 'ذكر';
      case Gender.female:
        return 'أنثى';
    }
  }

  static String translateUserType(UserType type) {
    switch (type) {
      case UserType.customer:
        return 'عميل';
      case UserType.captain:
        return 'كابتن';
      case UserType.admin:
        return 'مدير';
    }
  }

  // Enum helpers
  static OrderStatus orderStatusFromString(String? status) {
    switch (status) {
      case 'pending':
        return OrderStatus.pending;
      case 'searching':
        return OrderStatus.searching;
      case 'accepted':
        return OrderStatus.accepted;
      case 'picked_up':
      case 'pickedUp':
        return OrderStatus.pickedUp;
      case 'delivered':
        return OrderStatus.delivered;
      case 'cancelled':
        return OrderStatus.cancelled;
      case 'completed':
        return OrderStatus.completed;
      default:
        return OrderStatus.pending;
    }
  }

  static String orderStatusToString(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'pending';
      case OrderStatus.searching:
        return 'searching';
      case OrderStatus.accepted:
        return 'accepted';
      case OrderStatus.pickedUp:
        return 'picked_up';
      case OrderStatus.delivered:
        return 'delivered';
      case OrderStatus.cancelled:
        return 'cancelled';
      case OrderStatus.completed:
        return 'completed';
    }
  }

  // Mask phone number
  static String maskPhone(String phone) {
    if (phone.length < 7) return phone;
    return '${phone.substring(0, 4)}****${phone.substring(phone.length - 3)}';
  }
}
