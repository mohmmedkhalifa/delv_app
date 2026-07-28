import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/captain_model.dart';
import '../../models/order_model.dart';
import '../../models/api_response.dart';

class CaptainRemoteDataSource {
  final ApiClient _apiClient;

  CaptainRemoteDataSource(this._apiClient);

  Future<CaptainModel> getProfile() async {
    try {
      final response = await _apiClient.get('/captain/profile');
      final apiResponse = ApiResponse<CaptainModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => CaptainModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Profile not found');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<CaptainModel> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.put('/captain/profile', data: data);
      final apiResponse = ApiResponse<CaptainModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => CaptainModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to update profile');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<bool> toggleAvailability() async {
    try {
      final response = await _apiClient.patch('/captain/availability');
      final apiResponse = response.data as Map<String, dynamic>;
      final data = apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
      return data['available'] as bool? ?? false;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getStats() async {
    try {
      final response = await _apiClient.get('/captain/stats');
      final apiResponse = response.data as Map<String, dynamic>;
      return apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<CaptainModel>> getActiveCaptains() async {
    try {
      final response = await _apiClient.get('/captain/active');
      final apiResponse = PaginatedResponse<CaptainModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => CaptainModel.fromJson(data as Map<String, dynamic>),
      );
      return apiResponse.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<PaginatedResponse<OrderModel>> getMyOrders({
    String? status,
    int page = 1,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page};
      if (status != null) queryParams['status'] = status;
      final response = await _apiClient.get('/captain/orders', queryParameters: queryParams);
      return PaginatedResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<OrderModel>> getNearbyOrders() async {
    try {
      final response = await _apiClient.get('/captain/orders/nearby');
      final apiResponse = PaginatedResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
      return apiResponse.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<OrderModel> acceptOrder(String orderId) async {
    try {
      final response = await _apiClient.post('/captain/orders/$orderId/accept');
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

  Future<OrderModel> updateOrderStatus({
    required String orderId,
    required String status,
    Map<String, dynamic>? data,
  }) async {
    try {
      final body = <String, dynamic>{'status': status};
      if (data != null) body.addAll(data);
      final response = await _apiClient.patch('/captain/orders/$orderId/status', data: body);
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

  Future<Map<String, dynamic>> getEarnings() async {
    try {
      final response = await _apiClient.get('/captain/earnings');
      final apiResponse = response.data as Map<String, dynamic>;
      return apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await _apiClient.put('/captain/change-password', data: {
        'oldPassword': oldPassword,
        'newPassword': newPassword,
      });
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
