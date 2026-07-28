class SendMessageRequest {
  final String? orderId;
  final String senderId;
  final String receiverId;
  final String senderType;
  final String receiverType;
  final String? message;
  final String? image;

  const SendMessageRequest({
    this.orderId,
    required this.senderId,
    required this.receiverId,
    required this.senderType,
    required this.receiverType,
    this.message,
    this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'senderId': senderId,
      'receiverId': receiverId,
      'senderType': senderType,
      'receiverType': receiverType,
      'message': message,
      'image': image,
    };
  }
}

class MarkAsReadRequest {
  final List<String> messageIds;

  const MarkAsReadRequest({required this.messageIds});

  Map<String, dynamic> toJson() {
    return {
      'messageIds': messageIds,
    };
  }
}
