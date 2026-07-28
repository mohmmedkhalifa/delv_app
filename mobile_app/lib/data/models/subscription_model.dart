import '../../domain/entities/subscription.dart';

class SubscriptionModel extends Subscription {
  SubscriptionModel({
    required String id,
    required String captainId,
    String? paymentMethod,
    double? amount,
    String? paymentProofImage,
    String? senderName,
    DateTime? transactionDate,
    String? transactionId,
    String? status,
    String? reviewNote,
    DateTime? createdAt,
    DateTime? expiredAt,
  }) : super(
          id: id,
          captainId: captainId,
          paymentMethod: paymentMethod,
          amount: amount,
          paymentProofImage: paymentProofImage,
          senderName: senderName,
          transactionDate: transactionDate,
          transactionId: transactionId,
          status: status,
          reviewNote: reviewNote,
          createdAt: createdAt,
          expiredAt: expiredAt,
        );

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'] as String,
      captainId: json['captainId'] as String? ?? json['captain_id'] as String? ?? '',
      paymentMethod: json['paymentMethod'] as String? ?? json['payment_method'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      paymentProofImage: json['paymentProofImage'] as String? ?? json['payment_proof_image'] as String?,
      senderName: json['senderName'] as String? ?? json['sender_name'] as String?,
      transactionDate: json['transactionDate'] != null
          ? DateTime.parse(json['transactionDate'] as String)
          : json['transaction_date'] != null
              ? DateTime.parse(json['transaction_date'] as String)
              : null,
      transactionId: json['transactionId'] as String? ?? json['transaction_id'] as String?,
      status: json['status'] as String?,
      reviewNote: json['reviewNote'] as String? ?? json['review_note'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String)
              : null,
      expiredAt: json['expiredAt'] != null
          ? DateTime.parse(json['expiredAt'] as String)
          : json['expired_at'] != null
              ? DateTime.parse(json['expired_at'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'captainId': captainId,
      'paymentMethod': paymentMethod,
      'amount': amount,
      'paymentProofImage': paymentProofImage,
      'senderName': senderName,
      'transactionDate': transactionDate?.toIso8601String(),
      'transactionId': transactionId,
      'status': status,
      'reviewNote': reviewNote,
      'createdAt': createdAt?.toIso8601String(),
      'expiredAt': expiredAt?.toIso8601String(),
    };
  }

  Subscription toEntity() {
    return Subscription(
      id: id,
      captainId: captainId,
      paymentMethod: paymentMethod,
      amount: amount,
      paymentProofImage: paymentProofImage,
      senderName: senderName,
      transactionDate: transactionDate,
      transactionId: transactionId,
      status: status,
      reviewNote: reviewNote,
      createdAt: createdAt,
      expiredAt: expiredAt,
    );
  }

  factory SubscriptionModel.fromEntity(Subscription entity) {
    return SubscriptionModel(
      id: entity.id,
      captainId: entity.captainId,
      paymentMethod: entity.paymentMethod,
      amount: entity.amount,
      paymentProofImage: entity.paymentProofImage,
      senderName: entity.senderName,
      transactionDate: entity.transactionDate,
      transactionId: entity.transactionId,
      status: entity.status,
      reviewNote: entity.reviewNote,
      createdAt: entity.createdAt,
      expiredAt: entity.expiredAt,
    );
  }
}
