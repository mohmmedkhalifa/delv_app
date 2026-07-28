import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/entities/captain.dart';
import '../../../domain/entities/complaint.dart';
import '../../../domain/entities/user.dart';

final customerOrdersProvider = FutureProvider.autoDispose.family<List<Order>, int>((ref, page) async {
  final api = ref.watch(apiClientProvider);
  final response = await api.get('/user/orders', queryParameters: {'page': page});
  final data = response.data;
  final body = data is Map<String, dynamic> ? (data['data'] as Map<String, dynamic>? ?? data) : data;
  final ordersList = (body['orders'] as List<dynamic>? ?? []);
  return ordersList.map((e) => Order.fromJson(e as Map<String, dynamic>)).toList();
});

final customerActiveOrderProvider = FutureProvider.autoDispose<Order?>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final response = await api.get('/user/orders/active');
    final data = response.data;
    final body = data is Map<String, dynamic> ? (data['data'] as Map<String, dynamic>? ?? data) : data;
    if (body is Map<String, dynamic> && body.isNotEmpty) {
      return Order.fromJson(body);
    }
    return null;
  } catch (_) {
    return null;
  }
});

final customerUnreadNotificationsProvider = FutureProvider.autoDispose<int>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final response = await api.get('/notifications/unread/count');
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return data['count'] as int? ?? 0;
    }
    return 0;
  } catch (_) {
    return 0;
  }
});

final customerProfileProvider = FutureProvider.autoDispose<User?>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final response = await api.get('/user/profile');
    final data = response.data;
    final body = data is Map<String, dynamic> ? (data['data'] as Map<String, dynamic>? ?? data) : data;
    return User.fromJson(body as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});

final customerOrderStatsProvider = FutureProvider.autoDispose<({int totalOrders, double? averageRating, int? rating})?>((ref) async {
  final api = ref.watch(apiClientProvider);
  try {
    final response = await api.get('/user/orders/stats');
    final stats = response.data as Map<String, dynamic>;
    return (
      totalOrders: stats['totalOrders'] as int? ?? stats['total_orders'] as int? ?? 0,
      averageRating: (stats['averageRating'] as num?)?.toDouble() ?? (stats['average_rating'] as num?)?.toDouble(),
      rating: stats['rating'] as int?,
    );
  } catch (_) {
    return null;
  }
});

final customerComplaintsProvider = FutureProvider.autoDispose<List<Complaint>>((ref) async {
  final api = ref.watch(apiClientProvider);
  final response = await api.get('/user/complaints');
  final data = response.data;
  final list = data is List<dynamic> ? data : (data is Map<String, dynamic> ? data['data'] as List<dynamic>? ?? [] : []);
  return list.map((e) => Complaint.fromJson(e as Map<String, dynamic>)).toList();
});

final activeCaptainsProvider = FutureProvider.autoDispose<List<Captain>>((ref) async {
  final api = ref.watch(apiClientProvider);
  final response = await api.get('/captains/active');
  final data = response.data;
  final list = data is List<dynamic> ? data : (data is Map<String, dynamic> ? data['data'] as List<dynamic>? ?? [] : []);
  return list.map((e) => Captain.fromJson(e as Map<String, dynamic>)).toList();
});
