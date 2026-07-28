import '../entities/user.dart';
import '../entities/order.dart';
import '../entities/complaint.dart';

abstract class UserRepository {
  Future<User> getProfile();
  Future<User> updateProfile({
    String? fullName,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
  });
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  });
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    int page = 1,
  });
  Future<({int totalOrders, double? averageRating, int? rating})> getOrderStats();
  Future<Complaint> submitComplaint({
    required String captainId,
    required String orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  });
  Future<List<Complaint>> getMyComplaints();
}
