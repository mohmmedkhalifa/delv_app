import '../../domain/entities/captain.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/captain_repository.dart';
import '../datasources/remote/captain_remote_datasource.dart';
import '../datasources/local/auth_local_datasource.dart';

class CaptainRepositoryImpl implements CaptainRepository {
  final CaptainRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _authLocalDataSource;

  CaptainRepositoryImpl(this._remoteDataSource, this._authLocalDataSource);

  @override
  Future<Captain> getProfile() async {
    final captainModel = await _remoteDataSource.getProfile();
    await _authLocalDataSource.saveCaptainData(captainModel);
    return captainModel.toEntity();
  }

  @override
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
  }) async {
    final data = <String, dynamic>{};
    if (fullName != null) data['fullName'] = fullName;
    if (email != null) data['email'] = email;
    if (address != null) data['address'] = address;
    if (latitude != null) data['latitude'] = latitude;
    if (longitude != null) data['longitude'] = longitude;
    if (profileImage != null) data['profileImage'] = profileImage;
    if (vehicleType != null) data['vehicleType'] = vehicleType;
    if (vehicleModel != null) data['vehicleModel'] = vehicleModel;
    if (vehiclePlate != null) data['vehiclePlate'] = vehiclePlate;
    if (vehicleImage != null) data['vehicleImage'] = vehicleImage;
    if (vehicleInformation != null) data['vehicleInformation'] = vehicleInformation;

    final captainModel = await _remoteDataSource.updateProfile(data);
    await _authLocalDataSource.saveCaptainData(captainModel);
    return captainModel.toEntity();
  }

  @override
  Future<bool> toggleAvailability() async {
    return _remoteDataSource.toggleAvailability();
  }

  @override
  Future<({
    int totalOrders,
    int completedOrders,
    double? averageRating,
    double? totalEarnings,
  })> getStats() async {
    final stats = await _remoteDataSource.getStats();
    return (
      totalOrders: stats['totalOrders'] as int? ?? stats['total_orders'] as int? ?? 0,
      completedOrders: stats['completedOrders'] as int? ?? stats['completed_orders'] as int? ?? 0,
      averageRating: (stats['averageRating'] as num?)?.toDouble() ?? (stats['average_rating'] as num?)?.toDouble(),
      totalEarnings: (stats['totalEarnings'] as num?)?.toDouble() ?? (stats['total_earnings'] as num?)?.toDouble(),
    );
  }

  @override
  Future<List<Captain>> getActiveCaptains() async {
    final models = await _remoteDataSource.getActiveCaptains();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    String? status,
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getMyOrders(status: status, page: page);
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
  Future<List<Order>> getNearbyOrders() async {
    final models = await _remoteDataSource.getNearbyOrders();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Order> acceptOrder(String orderId) async {
    final orderModel = await _remoteDataSource.acceptOrder(orderId);
    return orderModel.toEntity();
  }

  @override
  Future<Order> updateOrderStatus({
    required String orderId,
    required String status,
    Map<String, dynamic>? data,
  }) async {
    final orderModel = await _remoteDataSource.updateOrderStatus(
      orderId: orderId,
      status: status,
      data: data,
    );
    return orderModel.toEntity();
  }

  @override
  Future<double> getEarnings() async {
    final earnings = await _remoteDataSource.getEarnings();
    return (earnings['totalEarnings'] as num?)?.toDouble() ?? (earnings['total_earnings'] as num?)?.toDouble() ?? 0.0;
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
}
