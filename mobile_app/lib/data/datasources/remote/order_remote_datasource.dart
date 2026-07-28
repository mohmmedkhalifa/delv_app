import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/order_model.dart';
import '../../models/order_request.dart';
import '../../models/api_response.dart';

class OrderRemoteDataSource {
  final ApiClient _apiClient;

  OrderRemoteDataSource(this._apiClient);

  Future<OrderModel> createOrder(CreateOrderRequest request) async {
    try {
      final response = await _apiClient.post('/orders', data: request.toJson());
      final apiResponse = ApiResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to create order');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<PaginatedResponse<OrderModel>> getMyOrders({int page = 1}) async {
    try {
      final response = await _apiClient.get('/orders', queryParameters: {'page': page});
      return PaginatedResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<PaginatedResponse<OrderModel>> getCaptainOrders({
    String? status,
    int page = 1,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page};
      if (status != null) queryParams['status'] = status;
      final response = await _apiClient.get('/orders', queryParameters: queryParams);
      return PaginatedResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<OrderModel> getOrderById(String id) async {
    try {
      final response = await _apiClient.get('/orders/$id');
      final apiResponse = ApiResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Order not found');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<OrderModel> acceptOrder(String id) async {
    try {
      final response = await _apiClient.post('/orders/$id/accept');
      final apiResponse = ApiResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to accept order');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<OrderModel> cancelOrder({
    required String id,
    required CancelOrderRequest request,
  }) async {
    try {
      final response = await _apiClient.post('/orders/$id/cancel', data: request.toJson());
      final apiResponse = ApiResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to cancel order');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<OrderModel> updateOrderStatus({
    required String id,
    required UpdateOrderStatusRequest request,
  }) async {
    try {
      final response = await _apiClient.patch('/orders/$id/status', data: request.toJson());
      final apiResponse = ApiResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to update order status');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<OrderModel>> getNearbyOrders() async {
    try {
      final response = await _apiClient.get('/orders/nearby');
      final apiResponse = PaginatedResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      return apiResponse.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getOrderStats() async {
    try {
      final response = await _apiClient.get('/orders/stats');
      final apiResponse = response.data as Map<String, dynamic>;
      return apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    final message = e.response?.data is Map
        ? (e.response!.data as Map)['message'] as String? ?? e.message
        : e.message;
    return Exception(message ?? 'An unexpected error occurred');
  }
}
