import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';

class _MockOrderRepository implements OrderRepository {
  final ApiClient _api;

  _MockOrderRepository(this._api);

  @override
  Future<Order> createOrder({
    required String customerId,
    double? pickupLatitude,
    double? pickupLongitude,
    String? pickupAddress,
    double? deliveryLatitude,
    double? deliveryLongitude,
    String? deliveryAddress,
    String? itemDescription,
    double? itemWeight,
    double? itemValue,
    String? pickupInstructions,
    String? deliveryInstructions,
    String? mapsInstructions,
    double? deliveryFee,
  }) async {
    final response = await _api.post('/orders', data: {
      'customerId': customerId,
      if (pickupLatitude != null) 'pickupLatitude': pickupLatitude,
      if (pickupLongitude != null) 'pickupLongitude': pickupLongitude,
      if (pickupAddress != null) 'pickupAddress': pickupAddress,
      if (deliveryLatitude != null) 'deliveryLatitude': deliveryLatitude,
      if (deliveryLongitude != null) 'deliveryLongitude': deliveryLongitude,
      if (deliveryAddress != null) 'deliveryAddress': deliveryAddress,
      if (itemDescription != null) 'itemDescription': itemDescription,
      if (itemWeight != null) 'itemWeight': itemWeight,
      if (itemValue != null) 'itemValue': itemValue,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      if (deliveryInstructions != null) 'deliveryInstructions': deliveryInstructions,
      if (mapsInstructions != null) 'mapsInstructions': mapsInstructions,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
    int page = 1,
  }) async {
    final response = await _api.get('/orders/my-orders', queryParameters: {'page': page});
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    final list = (body['orders'] as List<dynamic>?)
            ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return (
      orders: list,
      total: body['total'] as int? ?? list.length,
      page: body['page'] as int? ?? page,
      limit: body['limit'] as int? ?? 20,
      totalPages: body['totalPages'] as int? ?? 1,
      hasMore: body['hasMore'] as bool? ?? false,
    );
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getCaptainOrders({
    String? status,
    int page = 1,
  }) async {
    final response = await _api.get('/orders/captain/orders', queryParameters: {
      if (status != null) 'status': status,
      'page': page,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    final list = (body['orders'] as List<dynamic>?)
            ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return (
      orders: list,
      total: body['total'] as int? ?? list.length,
      page: body['page'] as int? ?? page,
      limit: body['limit'] as int? ?? 20,
      totalPages: body['totalPages'] as int? ?? 1,
      hasMore: body['hasMore'] as bool? ?? false,
    );
  }

  @override
  Future<Order> getOrderById(String id) async {
    final response = await _api.get('/orders/$id');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<Order> acceptOrder(String id) async {
    final response = await _api.patch('/orders/$id/accept');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<Order> cancelOrder({
    required String id,
    required String reason,
  }) async {
    final response = await _api.patch('/orders/$id/cancel', data: {
      'reason': reason,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<Order> updateOrderStatus({
    required String id,
    required String status,
  }) async {
    final response = await _api.patch('/orders/$id/update', data: {
      'status': status,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<List<Order>> getNearbyOrders() async {
    final response = await _api.get('/orders/nearby');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    final list = body is List<dynamic> ? body : <dynamic>[];
    return list
        .map((e) => Order.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<({int totalOrders, int completedOrders, double? averageRating})> getOrderStats() async {
    final response = await _api.get('/orders/stats');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    return (
      totalOrders: body['totalOrders'] as int? ?? 0,
      completedOrders: body['completedOrders'] as int? ?? 0,
      averageRating: (body['averageRating'] as num?)?.toDouble(),
    );
  }
}

class OrderState {
  final List<Order> currentOrders;
  final Order? selectedOrder;
  final List<Order> history;
  final bool isLoading;
  final String? error;

  OrderState({
    this.currentOrders = const [],
    this.selectedOrder,
    this.history = const [],
    this.isLoading = false,
    this.error,
  });

  OrderState copyWith({
    List<Order>? currentOrders,
    Order? selectedOrder,
    List<Order>? history,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      OrderState(
        currentOrders: currentOrders ?? this.currentOrders,
        selectedOrder: selectedOrder ?? this.selectedOrder,
        history: history ?? this.history,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
      );
}

class OrderNotifier extends StateNotifier<OrderState> {
  final OrderRepository _orderRepository;

  OrderNotifier(this._orderRepository) : super(OrderState());

  Future<void> createOrder({
    required String customerId,
    double? pickupLatitude,
    double? pickupLongitude,
    String? pickupAddress,
    double? deliveryLatitude,
    double? deliveryLongitude,
    String? deliveryAddress,
    String? itemDescription,
    double? itemWeight,
    double? itemValue,
    String? pickupInstructions,
    String? deliveryInstructions,
    String? mapsInstructions,
    double? deliveryFee,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final order = await _orderRepository.createOrder(
        customerId: customerId,
        pickupLatitude: pickupLatitude,
        pickupLongitude: pickupLongitude,
        pickupAddress: pickupAddress,
        deliveryLatitude: deliveryLatitude,
        deliveryLongitude: deliveryLongitude,
        deliveryAddress: deliveryAddress,
        itemDescription: itemDescription,
        itemWeight: itemWeight,
        itemValue: itemValue,
        pickupInstructions: pickupInstructions,
        deliveryInstructions: deliveryInstructions,
        mapsInstructions: mapsInstructions,
        deliveryFee: deliveryFee,
      );
      state = state.copyWith(
        currentOrders: [...state.currentOrders, order],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getOrders({int page = 1}) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final result = await _orderRepository.getMyOrders(page: page);
      final active = result.orders
          .where((o) =>
              o.status != 'delivered' &&
              o.status != 'cancelled' &&
              o.status != 'completed')
          .toList();
      final done = result.orders
          .where((o) =>
              o.status == 'delivered' ||
              o.status == 'cancelled' ||
              o.status == 'completed')
          .toList();
      state = state.copyWith(
        currentOrders: active,
        history: done,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getOrderById(String id) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final order = await _orderRepository.getOrderById(id);
      state = state.copyWith(selectedOrder: order, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> cancelOrder(String id, String reason) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final cancelled = await _orderRepository.cancelOrder(id: id, reason: reason);
      final idx = state.currentOrders.indexWhere((o) => o.id == id);
      if (idx >= 0) {
        final updated = [...state.currentOrders];
        updated.removeAt(idx);
        state = state.copyWith(
          currentOrders: updated,
          history: [...state.history, cancelled],
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getNearbyOrders() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final orders = await _orderRepository.getNearbyOrders();
      state = state.copyWith(currentOrders: orders, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }

  void setSelectedOrder(Order? order) {
    state = state.copyWith(selectedOrder: order);
  }
}

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockOrderRepository(api);
});

final orderProvider = StateNotifierProvider<OrderNotifier, OrderState>((ref) {
  final repo = ref.watch(orderRepositoryProvider);
  return OrderNotifier(repo);
});
