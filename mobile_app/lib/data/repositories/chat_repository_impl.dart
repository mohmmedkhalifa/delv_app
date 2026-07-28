import 'dart:async';
import '../../domain/entities/chat_message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/remote/chat_remote_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remoteDataSource;

  ChatRepositoryImpl(this._remoteDataSource);

  @override
  Future<ChatMessage> sendMessage(
    String conversationId,
    String content, {
    String type = 'text',
    Map<String, dynamic>? metadata,
  }) async {
    final chatMessageModel = await _remoteDataSource.sendMessage(
      conversationId,
      content,
      type: type,
      metadata: metadata,
    );
    return chatMessageModel.toEntity();
  }

  @override
  Future<List<ChatMessage>> getConversation(
    String conversationId, {
    int page = 1,
  }) async {
    final models = await _remoteDataSource.getConversation(
      conversationId,
      page: page,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<ChatMessage>> getOrderMessages(String orderId) async {
    final models = await _remoteDataSource.getOrderMessages(orderId);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> markAsRead(List<String> messageIds) async {
    await _remoteDataSource.markAsRead(messageIds);
  }

  @override
  Future<int> getUnreadCount(String conversationId) async {
    return _remoteDataSource.getUnreadCount(conversationId);
  }

  @override
  Stream<ChatMessage> messageStream(String conversationId) {
    return _remoteDataSource.messageStream(conversationId);
  }
}
