class ApiConstants {
  static const String apiPrefix = '';

  static const String _auth = '/auth';
  static const String _users = '/users';
  static const String _captains = '/captains';
  static const String _orders = '/orders';
  static const String _chat = '/chat';
  static const String _complaints = '/complaints';
  static const String _subscriptions = '/subscriptions';
  static const String _notifications = '/notifications';
  static const String _admin = '/admin';

  // Auth
  static const String authVerify = '$_auth/verify';
  static const String authVerifyOtp = '$_auth/verify-otp';
  static const String authRefreshToken = '$_auth/refresh-token';

  // Users
  static const String usersRegister = '$_users/register';
  static const String usersLogin = '$_users/login';
  static const String usersMe = '$_users/me';
  static const String usersUpdate = '$_users/me';
  static const String usersChangePassword = '$_users/change-password';
  static const String usersDeleteAccount = '$_users/delete-account';

  // Captains
  static const String captainsRegister = '$_captains/register';
  static const String captainsLogin = '$_captains/login';
  static const String captainsMe = '$_captains/me';
  static const String captainsUpdate = '$_captains/me';
  static const String captainsActive = '$_captains/active';
  static const String captainsStats = '$_captains/stats';
  static const String captainsChangePassword = '$_captains/change-password';
  static const String captainsUpdateLocation = '$_captains/location';
  static const String captainsToggleActive = '$_captains/toggle-active';

  // Orders
  static const String orders = '$_orders';
  static const String ordersMyOrders = '$_orders/my-orders';
  static const String ordersCancel = '$_orders/cancel';
  static const String ordersCaptainOrders = '$_orders/captain/orders';
  static const String ordersNearby = '$_orders/nearby';
  static const String ordersAccept = '$_orders/accept';
  static const String ordersPickup = '$_orders/pickup';
  static const String ordersDelivered = '$_orders/delivered';
  static const String ordersCaptainHistory = '$_orders/captain/history';

  // Chat
  static const String chatSend = '$_chat/send';
  static const String chatConversation = '$_chat/conversation';
  static const String chatOrder = '$_chat/order';

  // Complaints
  static const String complaints = '$_complaints';
  static const String complaintsMyComplaints = '$_complaints/my-complaints';

  // Subscriptions
  static const String subscriptions = '$_subscriptions';
  static const String subscriptionsCaptainStatus = '$_subscriptions/captain';
  static const String subscriptionsPay = '$_subscriptions/pay';
  static const String subscriptionsVerify = '$_subscriptions/verify';
  static const String subscriptionsManual = '$_subscriptions/manual';

  // Notifications
  static const String notifications = '$_notifications';
  static const String notificationsUnreadCount = '$_notifications/unread-count';
  static const String notificationsMarkRead = '$_notifications/mark-read';

  // Admin
  static const String adminDashboard = '$_admin/dashboard';
  static const String adminUsers = '$_admin/users';
  static const String adminCaptains = '$_admin/captains';
  static const String adminOrders = '$_admin/orders';
  static const String adminComplaints = '$_admin/complaints';
  static const String adminSubscriptions = '$_admin/subscriptions';
}
