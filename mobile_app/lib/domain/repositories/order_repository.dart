import '../entities/order.dart';

abstract class OrderRepository {
  Future<Order> createOrder({
    required String customerId,
    double? pickupLatitude,
    double? pickupLongitude,
    String? pickupAddress,
    double? deliveryLatitude,
    double? deliveryLongitude,
    String? deliveryAddress,
    String? itemDescription,
    double? itemWeight,
    double? itemValue,
    String? pickupInstructions,
    String? deliveryInstructions,
    String? mapsInstructions,
    double? deliveryFee,
  });
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    int page = 1,
  });
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getCaptainOrders({
    String? status,
    int page = 1,
  });
  Future<Order> getOrderById(String id);
  Future<Order> acceptOrder(String id);
  Future<Order> cancelOrder({
    required String id,
    required String reason,
  });
  Future<Order> updateOrderStatus({
    required String id,
    required String status,
  });
  Future<List<Order>> getNearbyOrders();
  Future<({int totalOrders, int completedOrders, double? averageRating})> getOrderStats();
}
