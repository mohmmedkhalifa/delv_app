import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/subscription_model.dart';
import '../../models/subscription_request.dart';
import '../../models/api_response.dart';

class SubscriptionRemoteDataSource {
  final ApiClient _apiClient;

  SubscriptionRemoteDataSource(this._apiClient);

  Future<Map<String, dynamic>> getCheckoutInfo() async {
    try {
      final response = await _apiClient.get('/subscriptions/checkout');
      final apiResponse = response.data as Map<String, dynamic>;
      return apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<SubscriptionModel> submitPayment(SubscriptionPaymentRequest request) async {
    try {
      final response = await _apiClient.post('/subscriptions/payment', data: request.toJson());
      final apiResponse = ApiResponse<SubscriptionModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => SubscriptionModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to submit payment');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<SubscriptionStatusResponse> getStatus() async {
    try {
      final response = await _apiClient.get('/subscriptions/status');
      return SubscriptionStatusResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<PaginatedResponse<SubscriptionModel>> getHistory({int page = 1}) async {
    try {
      final response = await _apiClient.get('/subscriptions/history', queryParameters: {'page': page});
      return PaginatedResponse<SubscriptionModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => SubscriptionModel.fromJson(data as Map<String, dynamic>),
      );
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
