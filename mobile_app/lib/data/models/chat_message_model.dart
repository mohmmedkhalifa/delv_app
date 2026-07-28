import '../../domain/entities/chat_message.dart';

class ChatMessageModel extends ChatMessage {
  ChatMessageModel({
    required String id,
    String? orderId,
    required String senderId,
    required String receiverId,
    required String senderType,
    required String receiverType,
    String? message,
    String? image,
    String? status,
    DateTime? readAt,
    DateTime? createdAt,
  }) : super(
          id: id,
          orderId: orderId,
          senderId: senderId,
          receiverId: receiverId,
          senderType: senderType,
          receiverType: receiverType,
          message: message,
          image: image,
          status: status,
          readAt: readAt,
          createdAt: createdAt,
        );

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'] as String,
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

  ChatMessage toEntity() {
    return ChatMessage(
      id: id,
      orderId: orderId,
      senderId: senderId,
      receiverId: receiverId,
      senderType: senderType,
      receiverType: receiverType,
      message: message,
      image: image,
      status: status,
      readAt: readAt,
      createdAt: createdAt,
    );
  }

  factory ChatMessageModel.fromEntity(ChatMessage entity) {
    return ChatMessageModel(
      id: entity.id,
      orderId: entity.orderId,
      senderId: entity.senderId,
      receiverId: entity.receiverId,
      senderType: entity.senderType,
      receiverType: entity.receiverType,
      message: entity.message,
      image: entity.image,
      status: entity.status,
      readAt: entity.readAt,
      createdAt: entity.createdAt,
    );
  }
}
