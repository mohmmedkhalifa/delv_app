import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/order_model.dart';
import '../../models/notification_model.dart';

class CacheLocalDataSource {
  final SharedPreferences _prefs;

  CacheLocalDataSource(this._prefs);

  static const _ordersCacheKey = 'cached_orders';
  static const _notificationsCacheKey = 'cached_notifications';
  static const _lastSyncKey = 'last_sync';

  Future<void> cacheOrders(List<OrderModel> orders) async {
    final jsonList = orders.map((o) => o.toJson()).toList();
    await _prefs.setString(_ordersCacheKey, jsonEncode(jsonList));
  }

  Future<List<OrderModel>> getCachedOrders() async {
    final data = _prefs.getString(_ordersCacheKey);
    if (data == null) return [];
    try {
      final List<dynamic> jsonList = jsonDecode(data) as List<dynamic>;
      return jsonList
          .map((item) => OrderModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> cacheNotifications(List<NotificationModel> notifications) async {
    final jsonList = notifications.map((n) => n.toJson()).toList();
    await _prefs.setString(_notificationsCacheKey, jsonEncode(jsonList));
  }

  Future<List<NotificationModel>> getCachedNotifications() async {
    final data = _prefs.getString(_notificationsCacheKey);
    if (data == null) return [];
    try {
      final List<dynamic> jsonList = jsonDecode(data) as List<dynamic>;
      return jsonList
          .map((item) => NotificationModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> setLastSync(DateTime time) async {
    await _prefs.setString(_lastSyncKey, time.toIso8601String());
  }

  Future<DateTime?> getLastSync() async {
    final data = _prefs.getString(_lastSyncKey);
    if (data == null) return null;
    try {
      return DateTime.parse(data);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearCache() async {
    await _prefs.remove(_ordersCacheKey);
    await _prefs.remove(_notificationsCacheKey);
    await _prefs.remove(_lastSyncKey);
  }
}
