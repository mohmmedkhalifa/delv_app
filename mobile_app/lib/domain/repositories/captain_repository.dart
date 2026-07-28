import '../entities/captain.dart';
import '../entities/order.dart';

abstract class CaptainRepository {
  Future<Captain> getProfile();
  Future<Captain> updateProfile({
    String? fullName,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
    String? vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? vehicleImage,
    String? vehicleInformation,
  });
  Future<bool> toggleAvailability();
  Future<({
    int totalOrders,
    int completedOrders,
    double? averageRating,
    double? totalEarnings,
  })> getStats();
  Future<List<Captain>> getActiveCaptains();
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    String? status,
    int page = 1,
  });
  Future<List<Order>> getNearbyOrders();
  Future<Order> acceptOrder(String orderId);
  Future<Order> updateOrderStatus({
    required String orderId,
    required String status,
    Map<String, dynamic>? data,
  });
  Future<double> getEarnings();
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  });
}
