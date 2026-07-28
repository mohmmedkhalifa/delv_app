// SharedPrefs keys
class PrefKeys {
  static const String themeMode = 'theme_mode';
  static const String language = 'language';
  static const String onboardingDone = 'onboarding_done';
  static const String userType = 'user_type';
  static const String isLoggedIn = 'is_logged_in';
  static const String fcmToken = 'fcm_token';
  static const String locationEnabled = 'location_enabled';
  static const String notificationsEnabled = 'notifications_enabled';
}

// Storage keys
class StorageKeys {
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userType = 'user_type';
  static const String userId = 'user_id';
}

// Enums
enum UserType { customer, captain, admin }

enum OrderStatus {
  pending,
  searching,
  accepted,
  pickedUp,
  delivered,
  cancelled,
  completed,
}

enum ComplaintStatus { pending, underReview, resolved, rejected }

enum SubscriptionStatus { active, expired, cancelled, pending }

enum PaymentMethod { cash, card, wallet }

enum Gender { male, female }

// Animation durations
class AnimationDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration pageTransition = Duration(milliseconds: 350);
}

// Padding & spacing
class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

// Order constants
class OrderConstants {
  static const double defaultSearchRadius = 5.0;
  static const int maxOrderNotesLength = 500;
  static const int maxComplaintLength = 1000;
  static const double minOrderAmount = 1.0;
  static const double maxOrderAmount = 99999.0;
}

// Captain constants
class CaptainConstants {
  static const double defaultLat = 31.5;
  static const double defaultLng = 34.75;
  static const int locationUpdateIntervalMs = 10000;
  static const double maxSearchDistanceKm = 20.0;
}

// Pagination
class Pagination {
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
}

// Image upload
class ImageUpload {
  static const int maxFileSizeMB = 5;
  static const List<String> allowedExtensions = ['jpg', 'jpeg', 'png', 'webp'];
  static const int maxImagesPerOrder = 5;
}
