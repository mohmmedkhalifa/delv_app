class Validators {
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'الحقل'} مطلوب';
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    final cleaned = value.replaceAll(RegExp(r'[^0-9+]'), '');
    if (cleaned.length < 10) {
      return 'رقم الهاتف يجب أن يكون 10 أرقام على الأقل';
    }
    if (!RegExp(r'^(\+972|05|0)?[0-9]{8,9}$').hasMatch(cleaned)) {
      return 'رقم هاتف غير صالح';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }
    if (value.length > 32) {
      return 'كلمة المرور يجب أن تكون أقل من 32 حرف';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.trim().isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }
    if (value != password) {
      return 'كلمة المرور غير متطابقة';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(value.trim())) {
      return 'البريد الإلكتروني غير صالح';
    }
    return null;
  }

  static String? nationalId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'رقم الهوية مطلوب';
    }
    final cleaned = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleaned.length != 9) {
      return 'رقم الهوية يجب أن يكون 9 أرقام';
    }
    return null;
  }

  static String? minLength(String? value, int min, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    if (value.trim().length < min) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون $min أحرف على الأقل';
    }
    return null;
  }

  static String? maxLength(String? value, int max, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (value.trim().length > max) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون أقل من $max حرف';
    }
    return null;
  }

  static String? positiveNumber(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'القيمة'} مطلوبة';
    }
    final number = double.tryParse(value.trim());
    if (number == null) {
      return '${fieldName ?? 'القيمة'} يجب أن تكون رقماً';
    }
    if (number <= 0) {
      return '${fieldName ?? 'القيمة'} يجب أن تكون أكبر من صفر';
    }
    return null;
  }

  static String? url(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (!RegExp(r'^https?://[^\s/$.?#].[^\s]*$').hasMatch(value.trim())) {
      return 'رابط غير صالح';
    }
    return null;
  }
}

extension ValidationExtension on String {
  String? get required => Validators.required(this);
  String? get phone => Validators.phone(this);
  String? get password => Validators.password(this);
  String? get email => Validators.email(this);
  String? get nationalId => Validators.nationalId(this);
}
