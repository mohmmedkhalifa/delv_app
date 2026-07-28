import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../../core/config/app_config.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/repositories/chat_repository.dart';

class _MockChatRepository implements ChatRepository {
  final ApiClient _api;
  io.Socket? _socket;

  _MockChatRepository(this._api);

  @override
  Future<List<ChatMessage>> getConversation(String conversationId,
      {int page = 1}) async {
    final response = await _api.get('/chat/conversations/$conversationId',
        queryParameters: {'page': page});
    return (response.data as List<dynamic>)
        .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<ChatMessage>> getOrderMessages(String orderId) async {
    final response = await _api.get('/chat/orders/$orderId/messages');
    return (response.data as List<dynamic>)
        .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ChatMessage> sendMessage(
    String conversationId,
    String content, {
    String type = 'text',
    Map<String, dynamic>? metadata,
  }) async {
    final response = await _api.post(
        '/chat/conversations/$conversationId/messages',
        data: {
          'message': content,
          'type': type,
          if (metadata != null) 'metadata': metadata,
        });
    return ChatMessage.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> markAsRead(List<String> messageIds) async {
    await _api.put('/chat/messages/read', data: {'messageIds': messageIds});
  }

  @override
  Future<int> getUnreadCount(String conversationId) async {
    final response =
        await _api.get('/chat/conversations/$conversationId/unread');
    return (response.data as Map<String, dynamic>)['count'] as int;
  }

  @override
  Stream<ChatMessage> messageStream(String conversationId) {
    _socket ??= io.io(
      AppConfig.wsUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    if (!_socket!.connected) {
      _socket!.connect();
    }

    _socket!.emit('join', {'conversationId': conversationId});

    final controller = StreamController<ChatMessage>.broadcast();

    _socket!.on('message', (data) {
      final message = ChatMessage.fromJson(data as Map<String, dynamic>);
      if (message.orderId == conversationId || message.id == conversationId) {
        controller.add(message);
      }
    });

    controller.onCancel = () {
      _socket!.off('message');
      _socket!.emit('leave', {'conversationId': conversationId});
    };

    return controller.stream;
  }
}

class ChatState {
  final List<ChatMessage> messages;
  final int unreadCount;
  final bool isLoading;
  final bool isConnected;
  final String? error;

  ChatState({
    this.messages = const [],
    this.unreadCount = 0,
    this.isLoading = false,
    this.isConnected = false,
    this.error,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    int? unreadCount,
    bool? isLoading,
    bool? isConnected,
    String? error,
    bool clearError = false,
  }) =>
      ChatState(
        messages: messages ?? this.messages,
        unreadCount: unreadCount ?? this.unreadCount,
        isLoading: isLoading ?? this.isLoading,
        isConnected: isConnected ?? this.isConnected,
        error: clearError ? null : error ?? this.error,
      );
}

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatRepository _chatRepository;
  StreamSubscription<ChatMessage>? _messageSubscription;

  ChatNotifier(this._chatRepository) : super(ChatState());

  Future<void> sendMessage(
    String conversationId,
    String content, {
    String type = 'text',
    Map<String, dynamic>? metadata,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final message = await _chatRepository.sendMessage(
        conversationId,
        content,
        type: type,
        metadata: metadata,
      );
      state = state.copyWith(
        messages: [...state.messages, message],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getConversation(String conversationId) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final messages = await _chatRepository.getConversation(conversationId);
      final unreadCount = messages.where((m) => m.status != 'read').length;
      state = state.copyWith(
        messages: messages,
        unreadCount: unreadCount,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getOrderMessages(String orderId) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final messages = await _chatRepository.getOrderMessages(orderId);
      state = state.copyWith(messages: messages, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> markAsRead(List<String> ids) async {
    try {
      await _chatRepository.markAsRead(ids);
      final updated = state.messages.map((m) {
        if (ids.contains(m.id)) {
          return m.copyWith(status: 'read');
        }
        return m;
      }).toList();
      final unreadCount = updated.where((m) => m.status != 'read').length;
      state = state.copyWith(messages: updated, unreadCount: unreadCount);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void connectToConversation(String conversationId) {
    state = state.copyWith(isConnected: true);
    _messageSubscription?.cancel();
    _messageSubscription =
        _chatRepository.messageStream(conversationId).listen((message) {
      state = state.copyWith(
        messages: [...state.messages, message],
        unreadCount: state.unreadCount + (message.status == 'read' ? 0 : 1),
      );
    });
  }

  void disconnect() {
    _messageSubscription?.cancel();
    _messageSubscription = null;
    state = state.copyWith(isConnected: false);
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }

  @override
  void dispose() {
    _messageSubscription?.cancel();
    super.dispose();
  }
}

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockChatRepository(api);
});

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final repo = ref.watch(chatRepositoryProvider);
  return ChatNotifier(repo);
});
