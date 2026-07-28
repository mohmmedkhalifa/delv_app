class ChatMessage {
  final String id;
  final String? orderId;
  final String senderId;
  final String receiverId;
  final String senderType;
  final String receiverType;
  final String? message;
  final String? image;
  final String? status;
  final DateTime? readAt;
  final DateTime? createdAt;

  const ChatMessage({
    required this.id,
    this.orderId,
    required this.senderId,
    required this.receiverId,
    required this.senderType,
    required this.receiverType,
    this.message,
    this.image,
    this.status,
    this.readAt,
    this.createdAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] as String? ?? '',
      orderId: json['orderId'] as String? ?? json['order_id'] as String?,
      senderId: json['senderId'] as String? ?? json['sender_id'] as String? ?? '',
      receiverId: json['receiverId'] as String? ?? json['receiver_id'] as String? ?? '',
      senderType: json['senderType'] as String? ?? json['sender_type'] as String? ?? '',
      receiverType: json['receiverType'] as String? ?? json['receiver_type'] as String? ?? '',
      message: json['message'] as String?,
      image: json['image'] as String?,
      status: json['status'] as String?,
      readAt: json['readAt'] != null
          ? DateTime.parse(json['readAt'] as String)
          : json['read_at'] != null
              ? DateTime.parse(json['read_at'] as String)
              : null,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'senderId': senderId,
      'receiverId': receiverId,
      'senderType': senderType,
      'receiverType': receiverType,
      'message': message,
      'image': image,
      'status': status,
      'readAt': readAt?.toIso8601String(),
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  ChatMessage copyWith({
    String? id,
    String? orderId,
    String? senderId,
    String? receiverId,
    String? senderType,
    String? receiverType,
    String? message,
    String? image,
    String? status,
    DateTime? readAt,
    DateTime? createdAt,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      senderType: senderType ?? this.senderType,
      receiverType: receiverType ?? this.receiverType,
      message: message ?? this.message,
      image: image ?? this.image,
      status: status ?? this.status,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
