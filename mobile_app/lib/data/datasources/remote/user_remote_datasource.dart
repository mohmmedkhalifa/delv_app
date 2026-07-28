import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/user_model.dart';
import '../../models/order_model.dart';
import '../../models/complaint_model.dart';
import '../../models/complaint_request.dart';
import '../../models/api_response.dart';

class UserRemoteDataSource {
  final ApiClient _apiClient;

  UserRemoteDataSource(this._apiClient);

  Future<UserModel> getProfile() async {
    try {
      final response = await _apiClient.get('/user/profile');
      final apiResponse = ApiResponse<UserModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => UserModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Profile not found');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.put('/user/profile', data: data);
      final apiResponse = ApiResponse<UserModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => UserModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to update profile');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await _apiClient.put('/user/change-password', data: {
        'oldPassword': oldPassword,
        'newPassword': newPassword,
      });
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<PaginatedResponse<OrderModel>> getMyOrders({int page = 1}) async {
    try {
      final response = await _apiClient.get('/user/orders', queryParameters: {'page': page});
      return PaginatedResponse<OrderModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => OrderModel.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getOrderStats() async {
    try {
      final response = await _apiClient.get('/user/orders/stats');
      final apiResponse = response.data as Map<String, dynamic>;
      return apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ComplaintModel> submitComplaint(CreateComplaintRequest request) async {
    try {
      final response = await _apiClient.post('/user/complaints', data: request.toJson());
      final apiResponse = ApiResponse<ComplaintModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => ComplaintModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to submit complaint');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<ComplaintModel>> getMyComplaints() async {
    try {
      final response = await _apiClient.get('/user/complaints');
      final apiResponse = PaginatedResponse<ComplaintModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => ComplaintModel.fromJson(data as Map<String, dynamic>),
      );
      return apiResponse.data;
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
