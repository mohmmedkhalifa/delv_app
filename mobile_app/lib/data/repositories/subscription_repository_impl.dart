import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../datasources/remote/subscription_remote_datasource.dart';
import '../models/subscription_request.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource _remoteDataSource;

  SubscriptionRepositoryImpl(this._remoteDataSource);

  @override
  Future<({double amount, String currency, String paymentMethods})> getCheckoutInfo() async {
    final info = await _remoteDataSource.getCheckoutInfo();
    return (
      amount: (info['amount'] as num?)?.toDouble() ?? 0.0,
      currency: info['currency'] as String? ?? 'ILS',
      paymentMethods: info['paymentMethods'] as String? ?? info['payment_methods'] as String? ?? '',
    );
  }

  @override
  Future<Subscription> submitPayment({
    required String paymentMethod,
    required double amount,
    String? paymentProofImage,
    String? senderName,
    DateTime? transactionDate,
    String? transactionId,
  }) async {
    final request = SubscriptionPaymentRequest(
      paymentMethod: paymentMethod,
      amount: amount,
      paymentProofImage: paymentProofImage,
      senderName: senderName,
      transactionDate: transactionDate?.toIso8601String(),
      transactionId: transactionId,
    );
    final subscriptionModel = await _remoteDataSource.submitPayment(request);
    return subscriptionModel.toEntity();
  }

  @override
  Future<({String status, bool isSubscribed, DateTime? expiresAt})> getStatus() async {
    final response = await _remoteDataSource.getStatus();
    return (
      status: response.status,
      isSubscribed: response.isSubscribed,
      expiresAt: response.expiresAt,
    );
  }

  @override
  Future<({List<Subscription> subscriptions, int total, int page, int limit, int totalPages, bool hasMore})> getHistory({
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getHistory(page: page);
    final subscriptions = response.data.map((model) => model.toEntity()).toList();
    return (
      subscriptions: subscriptions,
      total: response.meta?.total ?? 0,
      page: response.meta?.page ?? page,
      limit: response.meta?.limit ?? 20,
      totalPages: response.meta?.totalPages ?? 0,
      hasMore: response.meta?.hasMore ?? false,
    );
  }
}
