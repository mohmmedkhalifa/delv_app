import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/auth_request.dart';
import '../../models/user_model.dart';
import '../../models/captain_model.dart';

class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/login',
        data: request.toJson(),
      );
      return LoginResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<UserModel> registerCustomer(RegisterCustomerRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/register/customer',
        data: request.toJson(),
      );
      final apiResponse = response.data as Map<String, dynamic>;
      final data = apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
      return UserModel.fromJson(data['user'] as Map<String, dynamic>? ?? data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<CaptainModel> registerCaptain(RegisterCaptainRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/register/captain',
        data: request.toJson(),
      );
      final apiResponse = response.data as Map<String, dynamic>;
      final data = apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
      return CaptainModel.fromJson(data['captain'] as Map<String, dynamic>? ?? data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout');
    } on DioException {
      rethrow;
    }
  }

  Future<bool> verifyToken() async {
    try {
      final response = await _apiClient.get('/auth/verify');
      final apiResponse = response.data as Map<String, dynamic>;
      return apiResponse['success'] as bool? ?? false;
    } on DioException {
      return false;
    }
  }

  Exception _handleError(DioException e) {
    final message = e.response?.data is Map
        ? (e.response!.data as Map)['message'] as String? ?? e.message
        : e.message;
    return Exception(message ?? 'An unexpected error occurred');
  }
}

