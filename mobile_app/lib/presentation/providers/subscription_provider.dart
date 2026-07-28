import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';

class _MockSubscriptionRepository implements SubscriptionRepository {
  final ApiClient _api;

  _MockSubscriptionRepository(this._api);

  @override
  Future<({double amount, String currency, String paymentMethods})> getCheckoutInfo() async {
    final response = await _api.get('/captains/subscription/checkout');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    return (
      amount: (body['amount'] as num?)?.toDouble() ?? 10.0,
      currency: body['currency'] as String? ?? 'ILS',
      paymentMethods: body['paymentMethods'] as String? ?? 'Jawwal Pay, PalPay, Bank of Palestine',
    );
  }

  @override
  Future<({String status, bool isSubscribed, DateTime? expiresAt})> getStatus() async {
    final response = await _api.get('/subscriptions/captain/status');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    return (
      status: body['status'] as String? ?? 'inactive',
      isSubscribed: body['isSubscribed'] as bool? ?? false,
      expiresAt: body['expiresAt'] != null ? DateTime.parse(body['expiresAt'] as String) : null,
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
    final response = await _api.post('/captains/subscription/complete', data: {
      'paymentMethod': paymentMethod,
      'amount': amount,
      'receiptImage': paymentProofImage,
      if (senderName != null) 'senderName': senderName,
      if (transactionDate != null) 'transactionDate': transactionDate.toIso8601String(),
      if (transactionId != null) 'transactionId': transactionId,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Subscription.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<({List<Subscription> subscriptions, int total, int page, int limit, int totalPages, bool hasMore})> getHistory({
    int page = 1,
  }) async {
    final response = await _api.get('/subscriptions/captain/history', queryParameters: {'page': page});
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    final list = (body['subscriptions'] as List<dynamic>?)
            ?.map((e) => Subscription.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return (
      subscriptions: list,
      total: body['total'] as int? ?? list.length,
      page: body['page'] as int? ?? page,
      limit: body['limit'] as int? ?? 20,
      totalPages: body['totalPages'] as int? ?? 1,
      hasMore: body['hasMore'] as bool? ?? false,
    );
  }

  Future<void> _saveToken(String token) async {}
}

class SubscriptionState {
  final ({String status, bool isSubscribed, DateTime? expiresAt})? status;
  final List<Subscription> history;
  final ({double amount, String currency, String paymentMethods})? checkoutInfo;
  final bool isLoading;
  final String? error;

  SubscriptionState({
    this.status,
    this.history = const [],
    this.checkoutInfo,
    this.isLoading = false,
    this.error,
  });

  SubscriptionState copyWith({
    ({String status, bool isSubscribed, DateTime? expiresAt})? status,
    List<Subscription>? history,
    ({double amount, String currency, String paymentMethods})? checkoutInfo,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      SubscriptionState(
        status: status ?? this.status,
        history: history ?? this.history,
        checkoutInfo: checkoutInfo ?? this.checkoutInfo,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
      );
}

class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  final SubscriptionRepository _subscriptionRepository;

  SubscriptionNotifier(this._subscriptionRepository)
      : super(SubscriptionState());

  Future<void> getStatus() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final statusData = await _subscriptionRepository.getStatus();
      state = state.copyWith(status: statusData, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getCheckoutInfo() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final info = await _subscriptionRepository.getCheckoutInfo();
      state = state.copyWith(checkoutInfo: info, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> submitPayment({
    required String paymentMethod,
    required double amount,
    String? paymentProofImage,
    String? senderName,
    DateTime? transactionDate,
    String? transactionId,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      await _subscriptionRepository.submitPayment(
        paymentMethod: paymentMethod,
        amount: amount,
        paymentProofImage: paymentProofImage,
        senderName: senderName,
        transactionDate: transactionDate,
        transactionId: transactionId,
      );
      await getStatus();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getHistory({int page = 1}) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final result = await _subscriptionRepository.getHistory(page: page);
      final newList = page == 1
          ? result.subscriptions
          : [...state.history, ...result.subscriptions];
      state = state.copyWith(history: newList, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<bool> isSubscriptionValid() async {
    try {
      final statusData = await _subscriptionRepository.getStatus();
      return statusData.isSubscribed;
    } catch (_) {
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }
}

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockSubscriptionRepository(api);
});

final subscriptionProvider =
    StateNotifierProvider<SubscriptionNotifier, SubscriptionState>((ref) {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return SubscriptionNotifier(repo);
});
