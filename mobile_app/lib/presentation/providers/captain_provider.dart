import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/captain.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/captain_repository.dart';

class _MockCaptainRepository implements CaptainRepository {
  final ApiClient _api;

  _MockCaptainRepository(this._api);

  @override
  Future<Captain> getProfile() async {
    final response = await _api.get('/captains/me');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Captain.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<Captain> updateProfile({
    String? fullName,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
    String? vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? vehicleImage,
    String? vehicleInformation,
  }) async {
    final response = await _api.patch('/captains/me', data: {
      if (fullName != null) 'fullName': fullName,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (profileImage != null) 'profileImage': profileImage,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (vehicleModel != null) 'vehicleModel': vehicleModel,
      if (vehiclePlate != null) 'vehiclePlate': vehiclePlate,
      if (vehicleImage != null) 'vehicleImage': vehicleImage,
      if (vehicleInformation != null) 'vehicleInformation': vehicleInformation,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Captain.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<bool> toggleAvailability() async {
    await _api.patch('/captains/me', data: {'available': true});
    return true;
  }

  @override
  Future<({
    int totalOrders,
    int completedOrders,
    double? averageRating,
    double? totalEarnings,
  })> getStats() async {
    final response = await _api.get('/captains/stats');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    return (
      totalOrders: body['totalOrders'] as int? ?? 0,
      completedOrders: body['completedOrders'] as int? ?? 0,
      averageRating: (body['averageRating'] as num?)?.toDouble(),
      totalEarnings: (body['totalEarnings'] as num?)?.toDouble(),
    );
  }

  @override
  Future<List<Captain>> getActiveCaptains() async {
    final response = await _api.get('/captains/active');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    final list = body is List<dynamic> ? body : <dynamic>[];
    return list
        .map((e) => Captain.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<({List<Order> orders, int total, int page, int limit, int totalPages, bool hasMore})> getMyOrders({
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
    final list = (body['orders'] as List<dynamic>? ?? body as List<dynamic>?)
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
  Future<Order> acceptOrder(String orderId) async {
    final response = await _api.patch('/orders/$orderId/accept');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<Order> updateOrderStatus({
    required String orderId,
    required String status,
    Map<String, dynamic>? data,
  }) async {
    final response = await _api.patch('/orders/$orderId/update', data: {
      'status': status,
      if (data != null) ...data,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Order.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<double> getEarnings() async {
    final response = await _api.get('/captains/stats');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data as Map<String, dynamic>;
    return (body['totalEarnings'] as num?)?.toDouble() ?? 0.0;
  }

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await _api.post('/captains/change-password', data: {
      'oldPassword': oldPassword,
      'newPassword': newPassword,
    });
  }
}

class CaptainState {
  final Captain? profile;
  final bool isLoading;
  final String? error;
  final bool isAvailable;
  final List<Order> orders;
  final List<Order> nearbyOrders;
  final Map<String, dynamic>? stats;
  final double? earnings;

  CaptainState({
    this.profile,
    this.isLoading = false,
    this.error,
    this.isAvailable = false,
    this.orders = const [],
    this.nearbyOrders = const [],
    this.stats,
    this.earnings,
  });

  CaptainState copyWith({
    Captain? profile,
    bool? isLoading,
    String? error,
    bool? isAvailable,
    List<Order>? orders,
    List<Order>? nearbyOrders,
    Map<String, dynamic>? stats,
    double? earnings,
    bool clearError = false,
  }) =>
      CaptainState(
        profile: profile ?? this.profile,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
        isAvailable: isAvailable ?? this.isAvailable,
        orders: orders ?? this.orders,
        nearbyOrders: nearbyOrders ?? this.nearbyOrders,
        stats: stats ?? this.stats,
        earnings: earnings ?? this.earnings,
      );
}

class CaptainNotifier extends StateNotifier<CaptainState> {
  final CaptainRepository _captainRepository;

  CaptainNotifier(this._captainRepository) : super(CaptainState());

  Future<void> getProfile() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final profile = await _captainRepository.getProfile();
      state = state.copyWith(
        profile: profile,
        isAvailable: profile.available ?? false,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateProfile({
    String? fullName,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
    String? vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? vehicleImage,
    String? vehicleInformation,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final profile = await _captainRepository.updateProfile(
        fullName: fullName,
        email: email,
        address: address,
        latitude: latitude,
        longitude: longitude,
        profileImage: profileImage,
        vehicleType: vehicleType,
        vehicleModel: vehicleModel,
        vehiclePlate: vehiclePlate,
        vehicleImage: vehicleImage,
        vehicleInformation: vehicleInformation,
      );
      state = state.copyWith(
        profile: profile,
        isAvailable: profile.available ?? false,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleAvailability() async {
    state = state.copyWith(isLoading: true);
    try {
      await _captainRepository.toggleAvailability();
      state = state.copyWith(
        isAvailable: !state.isAvailable,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getStats() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final statsData = await _captainRepository.getStats();
      state = state.copyWith(
        stats: {
          'totalOrders': statsData.totalOrders,
          'completedOrders': statsData.completedOrders,
          'averageRating': statsData.averageRating,
          'totalEarnings': statsData.totalEarnings,
        },
        earnings: statsData.totalEarnings,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getOrders({String? status, int page = 1}) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final result = await _captainRepository.getMyOrders(
        status: status,
        page: page,
      );
      state = state.copyWith(orders: result.orders, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getNearbyOrders() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final orders = await _captainRepository.getNearbyOrders();
      state = state.copyWith(nearbyOrders: orders, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> acceptOrder(String id) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      await _captainRepository.acceptOrder(id);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateOrderStatus(
    String id,
    String status, {
    Map<String, dynamic>? data,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      await _captainRepository.updateOrderStatus(
        orderId: id,
        status: status,
        data: data,
      );
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getEarnings() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final earnings = await _captainRepository.getEarnings();
      state = state.copyWith(earnings: earnings, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }
}

final captainRepositoryProvider = Provider<CaptainRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockCaptainRepository(api);
});

final captainProvider =
    StateNotifierProvider<CaptainNotifier, CaptainState>((ref) {
  final repo = ref.watch(captainRepositoryProvider);
  return CaptainNotifier(repo);
});
