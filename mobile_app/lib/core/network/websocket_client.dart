import 'dart:async';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_config.dart';
import '../storage/secure_storage.dart';

final webSocketClientProvider = Provider<WebSocketClient>((ref) {
  final client = WebSocketClient();
  ref.onDispose(() => client.disconnect());
  return client;
});

class WebSocketClient {
  io.Socket? _socket;
  bool _isConnected = false;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 10;
  static const Duration _reconnectDelay = Duration(seconds: 3);

  final SecureStorage _secureStorage = SecureStorage();
  final _messageController = StreamController<Map<String, dynamic>>.broadcast();
  final _connectionStateController = StreamController<bool>.broadcast();

  Stream<Map<String, dynamic>> get messages => _messageController.stream;
  Stream<bool> get connectionState => _connectionStateController.stream;
  bool get isConnected => _isConnected;

  Future<void> connect() async {
    if (_isConnected) return;

    final token = await _secureStorage.getAccessToken();
    if (token == null) return;

    _socket = io.io(
      AppConfig.wsUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .enableForceNew()
          .disableAutoConnect()
          .build(),
    );

    _socket!.onConnect((_) {
      _isConnected = true;
      _reconnectAttempts = 0;
      _connectionStateController.add(true);
    });

    _socket!.onDisconnect((_) {
      _isConnected = false;
      _connectionStateController.add(false);
      _attemptReconnect();
    });

    _socket!.onConnectError((_) {
      _isConnected = false;
      _connectionStateController.add(false);
      _attemptReconnect();
    });

    _socket!.on('new_message', (data) {
      if (data is Map<String, dynamic>) {
        _messageController.add(data);
      }
    });

    _socket!.on('message_sent', (data) {
      if (data is Map<String, dynamic>) {
        _messageController.add({
          ...data,
          '_event': 'message_sent',
        });
      }
    });

    _socket!.on('order_update', (data) {
      if (data is Map<String, dynamic>) {
        _messageController.add({
          ...data,
          '_event': 'order_update',
        });
      }
    });

    _socket!.on('notification', (data) {
      if (data is Map<String, dynamic>) {
        _messageController.add({
          ...data,
          '_event': 'notification',
        });
      }
    });

    _socket!.connect();
  }

  void disconnect() {
    _reconnectTimer?.cancel();
    _reconnectAttempts = 0;
    _isConnected = false;
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
    _connectionStateController.add(false);
  }

  void _attemptReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(_reconnectDelay, () {
      _reconnectAttempts++;
      connect();
    });
  }

  void joinUserRoom(String userId) {
    _socket?.emit('join_user_room', {'userId': userId});
  }

  void leaveUserRoom(String userId) {
    _socket?.emit('leave_user_room', {'userId': userId});
  }

  void joinOrderRoom(String orderId) {
    _socket?.emit('join_order_room', {'orderId': orderId});
  }

  void leaveOrderRoom(String orderId) {
    _socket?.emit('leave_order_room', {'orderId': orderId});
  }

  void sendMessage({
    required String orderId,
    required String receiverId,
    required String receiverType,
    required String content,
    String? imageUrl,
  }) {
    _socket?.emit('send_message', {
      'orderId': orderId,
      'receiverId': receiverId,
      'receiverType': receiverType,
      'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
    });
  }

  void markRead({
    required String conversationId,
    required String otherUserId,
  }) {
    _socket?.emit('mark_read', {
      'conversationId': conversationId,
      'otherUserId': otherUserId,
    });
  }

  void updateLocation({
    required double lat,
    required double lng,
  }) {
    _socket?.emit('update_location', {
      'lat': lat,
      'lng': lng,
    });
  }

  void dispose() {
    _reconnectTimer?.cancel();
    _messageController.close();
    _connectionStateController.close();
    disconnect();
  }
}
