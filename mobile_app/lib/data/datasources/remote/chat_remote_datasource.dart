import 'dart:async';
import 'package:dio/dio.dart';
import '../../../core/config/app_config.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/entities/chat_message.dart';
import '../../models/chat_message_model.dart';
import '../../models/api_response.dart';

class ChatRemoteDataSource {
  final ApiClient _apiClient;

  ChatRemoteDataSource(this._apiClient);

  Future<ChatMessageModel> sendMessage(
    String conversationId,
    String content, {
    String type = 'text',
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _apiClient.post('/chat/conversations/$conversationId/messages', data: {
        'message': content,
        'type': type,
        if (metadata != null) 'metadata': metadata,
      });
      final apiResponse = ApiResponse<ChatMessageModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => ChatMessageModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to send message');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<ChatMessageModel>> getConversation(
    String conversationId, {
    int page = 1,
  }) async {
    try {
      final response = await _apiClient.get(
        '/chat/conversations/$conversationId',
        queryParameters: {'page': page},
      );
      final d = response.data;
      final list = d is List<dynamic>
          ? d.cast<Map<String, dynamic>>()
          : (d is Map<String, dynamic>
              ? (d['data'] as List<dynamic>?)?.cast<Map<String, dynamic>>() ?? <Map<String, dynamic>>[]
              : <Map<String, dynamic>>[]);
      return list.map((e) => ChatMessageModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<ChatMessageModel>> getOrderMessages(String orderId) async {
    try {
      final response = await _apiClient.get('/chat/orders/$orderId/messages');
      final d = response.data;
      final list = d is List<dynamic>
          ? d.cast<Map<String, dynamic>>()
          : (d is Map<String, dynamic>
              ? (d['data'] as List<dynamic>?)?.cast<Map<String, dynamic>>() ?? <Map<String, dynamic>>[]
              : <Map<String, dynamic>>[]);
      return list.map((e) => ChatMessageModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> markAsRead(List<String> messageIds) async {
    try {
      await _apiClient.put('/chat/messages/read', data: {'messageIds': messageIds});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<int> getUnreadCount(String conversationId) async {
    try {
      final response = await _apiClient.get('/chat/conversations/$conversationId/unread');
      final d = response.data;
      final body = d is Map<String, dynamic> ? d : <String, dynamic>{};
      final data = body['data'] as Map<String, dynamic>? ?? body;
      return data['count'] as int? ?? 0;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Stream<ChatMessage> messageStream(String conversationId) {
    final streamController = StreamController<ChatMessage>.broadcast();
    streamController.onCancel = () {
      streamController.close();
    };
    return streamController.stream;
  }

  Exception _handleError(DioException e) {
    final message = e.response?.data is Map
        ? (e.response!.data as Map)['message'] as String? ?? e.message
        : e.message;
    return Exception(message ?? 'An unexpected error occurred');
  }
}
