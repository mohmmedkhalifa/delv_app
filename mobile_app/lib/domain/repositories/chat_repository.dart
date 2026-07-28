import 'dart:async';
import '../entities/chat_message.dart';

abstract class ChatRepository {
  Future<ChatMessage> sendMessage(
    String conversationId,
    String content, {
    String type = 'text',
    Map<String, dynamic>? metadata,
  });
  Future<List<ChatMessage>> getConversation(
    String conversationId, {
    int page = 1,
  });
  Future<List<ChatMessage>> getOrderMessages(String orderId);
  Future<void> markAsRead(List<String> messageIds);
  Future<int> getUnreadCount(String conversationId);
  Stream<ChatMessage> messageStream(String conversationId);
}
