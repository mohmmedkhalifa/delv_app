import '../../domain/entities/user.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/complaint.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/remote/user_remote_datasource.dart';
import '../datasources/local/auth_local_datasource.dart';
import '../models/complaint_request.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _authLocalDataSource;

  UserRepositoryImpl(this._remoteDataSource, this._authLocalDataSource);

  @override
  Future<User> getProfile() async {
    final userModel = await _remoteDataSource.getProfile();
    await _authLocalDataSource.saveUserData(userModel);
    return userModel.toEntity();
  }

  @override
  Future<User> updateProfile({
    String? fullName,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
  }) async {
    final data = <String, dynamic>{};
    if (fullName != null) data['fullName'] = fullName;
    if (email != null) data['email'] = email;
    if (address != null) data['address'] = address;
    if (latitude != null) data['latitude'] = latitude;
    if (longitude != null) data['longitude'] = longitude;
    if (profileImage != null) data['profileImage'] = profileImage;

    final userModel = await _remoteDataSource.updateProfile(data);
    await _authLocalDataSource.saveUserData(userModel);
    return userModel.toEntity();
  }

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await _remoteDataSource.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getMyOrders(page: page);
    final orders = response.data.map((model) => model.toEntity()).toList();
    return (
      orders: orders,
      total: response.meta?.total ?? 0,
      page: response.meta?.page ?? page,
      limit: response.meta?.limit ?? 20,
      totalPages: response.meta?.totalPages ?? 0,
      hasMore: response.meta?.hasMore ?? false,
    );
  }

  @override
  Future<({int totalOrders, double? averageRating, int? rating})> getOrderStats() async {
    final stats = await _remoteDataSource.getOrderStats();
    return (
      totalOrders: stats['totalOrders'] as int? ?? stats['total_orders'] as int? ?? 0,
      averageRating: (stats['averageRating'] as num?)?.toDouble() ?? (stats['average_rating'] as num?)?.toDouble(),
      rating: stats['rating'] as int?,
    );
  }

  @override
  Future<Complaint> submitComplaint({
    required String captainId,
    required String orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  }) async {
    final user = await _authLocalDataSource.getUserData();
    final request = CreateComplaintRequest(
      complainantId: user?.id ?? '',
      complainantType: 'user',
      captainId: captainId,
      orderId: orderId,
      category: category,
      title: title,
      description: description,
      evidence: evidence,
    );
    final complaintModel = await _remoteDataSource.submitComplaint(request);
    return complaintModel.toEntity();
  }

  @override
  Future<List<Complaint>> getMyComplaints() async {
    final models = await _remoteDataSource.getMyComplaints();
    return models.map((m) => m.toEntity()).toList();
  }
}
