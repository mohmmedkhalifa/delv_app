import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/remote/order_remote_datasource.dart';
import '../datasources/local/cache_local_datasource.dart';
import '../models/order_request.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource _remoteDataSource;
  final CacheLocalDataSource _cacheLocalDataSource;

  OrderRepositoryImpl(this._remoteDataSource, this._cacheLocalDataSource);

  @override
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
  }) async {
    final request = CreateOrderRequest(
      customerId: customerId,
      pickupLatitude: pickupLatitude,
      pickupLongitude: pickupLongitude,
      pickupAddress: pickupAddress,
      deliveryLatitude: deliveryLatitude,
      deliveryLongitude: deliveryLongitude,
      deliveryAddress: deliveryAddress,
      itemDescription: itemDescription,
      itemWeight: itemWeight,
      itemValue: itemValue,
      pickupInstructions: pickupInstructions,
      deliveryInstructions: deliveryInstructions,
      mapsInstructions: mapsInstructions,
      deliveryFee: deliveryFee,
    );
    final orderModel = await _remoteDataSource.createOrder(request);
    return orderModel.toEntity();
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    int page = 1,
  }) async {
    try {
      final response = await _remoteDataSource.getMyOrders(page: page);
      final orders = response.data.map((model) => model.toEntity()).toList();
      await _cacheLocalDataSource.cacheOrders(response.data);
      return (
        orders: orders,
        total: response.meta?.total ?? 0,
        page: response.meta?.page ?? page,
        limit: response.meta?.limit ?? 20,
        totalPages: response.meta?.totalPages ?? 0,
        hasMore: response.meta?.hasMore ?? false,
      );
    } catch (_) {
      final cached = await _cacheLocalDataSource.getCachedOrders();
      return (
        orders: cached.map((m) => m.toEntity()).toList(),
        total: cached.length,
        page: 1,
        limit: cached.length,
        totalPages: 1,
        hasMore: false,
      );
    }
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getCaptainOrders({
    String? status,
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getCaptainOrders(status: status, page: page);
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
  Future<Order> getOrderById(String id) async {
    final orderModel = await _remoteDataSource.getOrderById(id);
    return orderModel.toEntity();
  }

  @override
  Future<Order> acceptOrder(String id) async {
    final orderModel = await _remoteDataSource.acceptOrder(id);
    return orderModel.toEntity();
  }

  @override
  Future<Order> cancelOrder({
    required String id,
    required String reason,
  }) async {
    final request = CancelOrderRequest(reason: reason);
    final orderModel = await _remoteDataSource.cancelOrder(id: id, request: request);
    return orderModel.toEntity();
  }

  @override
  Future<Order> updateOrderStatus({
    required String id,
    required String status,
  }) async {
    final request = UpdateOrderStatusRequest(status: status);
    final orderModel = await _remoteDataSource.updateOrderStatus(id: id, request: request);
    return orderModel.toEntity();
  }

  @override
  Future<List<Order>> getNearbyOrders() async {
    final models = await _remoteDataSource.getNearbyOrders();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<({int totalOrders, int completedOrders, double? averageRating})> getOrderStats() async {
    final stats = await _remoteDataSource.getOrderStats();
    return (
      totalOrders: stats['totalOrders'] as int? ?? stats['total_orders'] as int? ?? 0,
      completedOrders: stats['completedOrders'] as int? ?? stats['completed_orders'] as int? ?? 0,
      averageRating: (stats['averageRating'] as num?)?.toDouble() ?? (stats['average_rating'] as num?)?.toDouble(),
    );
  }
}
