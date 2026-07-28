class SubscriptionPaymentRequest {
  final String paymentMethod;
  final double amount;
  final String? paymentProofImage;
  final String? senderName;
  final String? transactionDate;
  final String? transactionId;

  const SubscriptionPaymentRequest({
    required this.paymentMethod,
    required this.amount,
    this.paymentProofImage,
    this.senderName,
    this.transactionDate,
    this.transactionId,
  });

  Map<String, dynamic> toJson() {
    return {
      'paymentMethod': paymentMethod,
      'amount': amount,
      'paymentProofImage': paymentProofImage,
      'senderName': senderName,
      'transactionDate': transactionDate,
      'transactionId': transactionId,
    };
  }
}

class SubscriptionStatusResponse {
  final String status;
  final bool isSubscribed;
  final DateTime? expiresAt;

  const SubscriptionStatusResponse({
    required this.status,
    required this.isSubscribed,
    this.expiresAt,
  });

  factory SubscriptionStatusResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    return SubscriptionStatusResponse(
      status: data['status'] as String? ?? '',
      isSubscribed: data['isSubscribed'] as bool? ?? data['is_subscribed'] as bool? ?? false,
      expiresAt: data['expiresAt'] != null
          ? DateTime.parse(data['expiresAt'] as String)
          : data['expires_at'] != null
              ? DateTime.parse(data['expires_at'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'isSubscribed': isSubscribed,
      'expiresAt': expiresAt?.toIso8601String(),
    };
  }
}
