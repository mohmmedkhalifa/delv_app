import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/notification_model.dart';
import '../../models/api_response.dart';

class NotificationRemoteDataSource {
  final ApiClient _apiClient;

  NotificationRemoteDataSource(this._apiClient);

  Future<PaginatedResponse<NotificationModel>> getNotifications({int page = 1}) async {
    try {
      final response = await _apiClient.get('/notifications', queryParameters: {'page': page});
      return PaginatedResponse<NotificationModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => NotificationModel.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<int> getUnreadCount() async {
    try {
      final response = await _apiClient.get('/notifications/unread-count');
      final apiResponse = response.data as Map<String, dynamic>;
      final data = apiResponse['data'] as Map<String, dynamic>? ?? apiResponse;
      return data['count'] as int? ?? 0;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await _apiClient.put('/notifications/$id/read');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _apiClient.put('/notifications/read-all');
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
