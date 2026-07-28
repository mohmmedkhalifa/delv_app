import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// String extensions
extension StringExtensions on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get toArabicNumerals {
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    final buffer = StringBuffer();
    for (var char in runes) {
      final str = String.fromCharCode(char);
      if (str.codeUnitAt(0) >= 48 && str.codeUnitAt(0) <= 57) {
        buffer.write(arabic[str.codeUnitAt(0) - 48]);
      } else {
        buffer.write(str);
      }
    }
    return buffer.toString();
  }

  String get toEnglishNumerals {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    final buffer = StringBuffer();
    for (var char in runes) {
      final str = String.fromCharCode(char);
      final index = arabic.indexOf(str);
      if (index >= 0) {
        buffer.write(english[index]);
      } else {
        buffer.write(str);
      }
    }
    return buffer.toString();
  }

  bool get isValidPhone {
    return RegExp(r'^(\+972|05|0)?[0-9]{8,9}$').hasMatch(this);
  }

  bool get isValidEmail {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(this);
  }

  bool get isValidPassword {
    return length >= 6 && length <= 32;
  }

  String get maskedPhone {
    if (length < 7) return this;
    return '${substring(0, 4)}****${substring(length - 3)}';
  }
}

// BuildContext extensions
extension BuildContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;
  bool get isDark => theme.brightness == Brightness.dark;
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
  double get statusBarHeight => mediaQuery.padding.top;
  double get bottomBarHeight => mediaQuery.padding.bottom;

  NavigatorState get navigator => Navigator.of(this);

  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: isError ? colorScheme.onError : null),
        ),
        backgroundColor: isError ? colorScheme.error : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        margin: EdgeInsets.all(16.w),
      ),
    );
  }

  void showSuccessSnackBar(String message) {
    showSnackBar(message);
  }

  void showErrorSnackBar(String message) {
    showSnackBar(message, isError: true);
  }

  void showLoadingDialog() {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: CircularProgressIndicator(
                color: colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void hideLoadingDialog() {
    if (Navigator.of(this, rootNavigator: true).canPop()) {
      Navigator.of(this, rootNavigator: true).pop();
    }
  }

  Future<void> pushNamed(String routeName, {Object? arguments}) {
    return navigator.pushNamed(routeName, arguments: arguments);
  }

  Future<void> pushReplacementNamed(String routeName, {Object? arguments}) {
    return navigator.pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<void> pushNamedAndRemoveUntil(String routeName,
      {Object? arguments, RoutePredicate? predicate}) {
    return navigator.pushNamedAndRemoveUntil(
      routeName,
      predicate ?? (_) => false,
      arguments: arguments,
    );
  }

  void popUntil(String routeName) {
    navigator.popUntil(ModalRoute.withName(routeName));
  }

  void pop() => navigator.pop();
}

// DateTime extensions
extension DateTimeExtensions on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  bool get isThisWeek {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    return isAfter(weekStart.subtract(const Duration(days: 1)));
  }

  bool get isThisMonth {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }

  bool get isThisYear {
    final now = DateTime.now();
    return year == now.year;
  }

  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inSeconds < 60) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    if (diff.inDays < 7) return 'منذ ${diff.inDays} يوم';
    if (diff.inDays < 30) return 'منذ ${(diff.inDays / 7).floor()} أسبوع';
    if (diff.inDays < 365) return 'منذ ${(diff.inDays / 30).floor()} شهر';
    return 'منذ ${(diff.inDays / 365).floor()} سنة';
  }

  String format({String pattern = 'yyyy/MM/dd'}) {
    final fmt = _DateFormatter();
    return fmt.format(this, pattern);
  }

  String formatTime({String pattern = 'HH:mm'}) {
    final fmt = _DateFormatter();
    return fmt.format(this, pattern);
  }

  DateTime get startOfDay => DateTime(year, month, day);
  DateTime get endOfDay =>
      DateTime(year, month, day, 23, 59, 59, 999);
  DateTime get startOfMonth => DateTime(year, month, 1);
  DateTime get endOfMonth =>
      DateTime(year, month + 1, 0, 23, 59, 59, 999);
  DateTime get startOfWeek =>
      subtract(Duration(days: weekday - 1)).startOfDay;
  DateTime get endOfWeek =>
      add(Duration(days: 7 - weekday)).endOfDay;
}

class _DateFormatter {
  String format(DateTime date, String pattern) {
    final arDigits = (String s) {
      const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
      return s.split('').map((c) {
        final i = int.tryParse(c);
        return i != null ? arabic[i] : c;
      }).join();
    };

    var result = pattern
        .replaceAll('yyyy', date.year.toString().padLeft(4, '0'))
        .replaceAll('yy', date.year.toString().padLeft(2, '0').substring(2))
        .replaceAll('MM', date.month.toString().padLeft(2, '0'))
        .replaceAll('dd', date.day.toString().padLeft(2, '0'))
        .replaceAll('HH', date.hour.toString().padLeft(2, '0'))
        .replaceAll('mm', date.minute.toString().padLeft(2, '0'))
        .replaceAll('ss', date.second.toString().padLeft(2, '0'));

    return arDigits(result);
  }
}

// Double extensions
extension DoubleExtensions on double {
  double get w => ScreenUtil().setWidth(this);
  double get h => ScreenUtil().setHeight(this);
  double get r => ScreenUtil().radius(this);
  double get sp => ScreenUtil().setSp(this);
}

// Int extensions
extension IntExtensions on int {
  double get w => ScreenUtil().setWidth(toDouble());
  double get h => ScreenUtil().setHeight(toDouble());
  double get r => ScreenUtil().radius(toDouble());
  double get sp => ScreenUtil().setSp(toDouble());
}

// EdgeInsets extensions
extension EdgeInsetsExtensions on EdgeInsets {
  EdgeInsets get rtl {
    return resolve(TextDirection.rtl);
  }
}
