import '../entities/subscription.dart';

abstract class SubscriptionRepository {
  Future<({double amount, String currency, String paymentMethods})> getCheckoutInfo();
  Future<Subscription> submitPayment({
    required String paymentMethod,
    required double amount,
    String? paymentProofImage,
    String? senderName,
    DateTime? transactionDate,
    String? transactionId,
  });
  Future<({String status, bool isSubscribed, DateTime? expiresAt})> getStatus();
  Future<({List<Subscription> subscriptions, int total, int page, int limit, int totalPages, bool hasMore})> getHistory({
    int page = 1,
  });
}
