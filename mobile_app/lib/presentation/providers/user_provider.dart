import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/complaint.dart';
import '../../domain/repositories/user_repository.dart';

class _MockUserRepository implements UserRepository {
  final ApiClient _api;

  _MockUserRepository(this._api);

  @override
  Future<User> getProfile() async {
    final response = await _api.get('/user/profile');
    return User.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<User> updateProfile({
    String? fullName,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
  }) async {
    final data = <String, dynamic>{};
    if (fullName != null) data['fullName'] = fullName;
    if (email != null) data['email'] = email;
    if (address != null) data['address'] = address;
    if (latitude != null) data['latitude'] = latitude;
    if (longitude != null) data['longitude'] = longitude;
    if (profileImage != null) data['profileImage'] = profileImage;
    final response = await _api.put('/user/profile', data: data);
    return User.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await _api.put('/user/change-password', data: {
      'oldPassword': oldPassword,
      'newPassword': newPassword,
    });
  }

  @override
  Future<({
    List<Order> orders,
    int total,
    int page,
    int limit,
    int totalPages,
    bool hasMore,
  })> getMyOrders({int page = 1}) async {
    final response = await _api.get('/user/orders', queryParameters: {'page': page});
    final data = response.data as Map<String, dynamic>;
    final body = data['data'] as Map<String, dynamic>? ?? data;
    final ordersList = (body['orders'] as List<dynamic>?)
            ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    final meta = body['meta'] as Map<String, dynamic>?;
    return (
      orders: ordersList,
      total: meta?['total'] as int? ?? ordersList.length,
      page: meta?['page'] as int? ?? page,
      limit: meta?['limit'] as int? ?? 20,
      totalPages: meta?['totalPages'] as int? ?? meta?['total_pages'] as int? ?? 1,
      hasMore: meta?['hasMore'] as bool? ?? meta?['has_more'] as bool? ?? false,
    );
  }

  @override
  Future<({int totalOrders, double? averageRating, int? rating})> getOrderStats() async {
    final response = await _api.get('/user/orders/stats');
    final stats = response.data as Map<String, dynamic>;
    return (
      totalOrders: stats['totalOrders'] as int? ?? stats['total_orders'] as int? ?? 0,
      averageRating: (stats['averageRating'] as num?)?.toDouble() ?? (stats['average_rating'] as num?)?.toDouble(),
      rating: stats['rating'] as int?,
    );
  }

  @override
  Future<Complaint> submitComplaint({
    required String captainId,
    required String orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  }) async {
    final response = await _api.post('/user/complaints', data: {
      'captainId': captainId,
      'orderId': orderId,
      'category': category,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (evidence != null) 'evidence': evidence,
    });
    return Complaint.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<List<Complaint>> getMyComplaints() async {
    final response = await _api.get('/user/complaints');
    return (response.data as List<dynamic>)
        .map((e) => Complaint.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

class UserState {
  final User? profile;
  final bool isLoading;
  final String? error;
  final List<Order> orders;
  final int totalOrders;
  final bool hasMore;
  final ({int totalOrders, double? averageRating, int? rating})? orderStats;
  final List<Complaint> complaints;

  UserState({
    this.profile,
    this.isLoading = false,
    this.error,
    this.orders = const [],
    this.totalOrders = 0,
    this.hasMore = false,
    this.orderStats,
    this.complaints = const [],
  });

  UserState copyWith({
    User? profile,
    bool? isLoading,
    String? error,
    List<Order>? orders,
    int? totalOrders,
    bool? hasMore,
    ({int totalOrders, double? averageRating, int? rating})? orderStats,
    List<Complaint>? complaints,
    bool clearError = false,
  }) =>
      UserState(
        profile: profile ?? this.profile,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
        orders: orders ?? this.orders,
        totalOrders: totalOrders ?? this.totalOrders,
        hasMore: hasMore ?? this.hasMore,
        orderStats: orderStats ?? this.orderStats,
        complaints: complaints ?? this.complaints,
      );
}

class UserNotifier extends StateNotifier<UserState> {
  final UserRepository _userRepository;
  int _currentPage = 1;

  UserNotifier(this._userRepository) : super(UserState());

  Future<void> getProfile() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final profile = await _userRepository.getProfile();
      state = state.copyWith(profile: profile, isLoading: false);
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
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final profile = await _userRepository.updateProfile(
        fullName: fullName,
        email: email,
        address: address,
        latitude: latitude,
        longitude: longitude,
        profileImage: profileImage,
      );
      state = state.copyWith(profile: profile, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getOrders({bool refresh = false}) async {
    if (refresh) _currentPage = 1;
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final result = await _userRepository.getMyOrders(page: _currentPage);
      final orders = refresh ? result.orders : [...state.orders, ...result.orders];
      state = state.copyWith(
        orders: orders,
        totalOrders: result.total,
        hasMore: result.hasMore,
        isLoading: false,
      );
      _currentPage++;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getOrderStats() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final stats = await _userRepository.getOrderStats();
      state = state.copyWith(orderStats: stats, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getComplaints() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final complaints = await _userRepository.getMyComplaints();
      state = state.copyWith(complaints: complaints, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> createComplaint({
    required String captainId,
    required String orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final complaint = await _userRepository.submitComplaint(
        captainId: captainId,
        orderId: orderId,
        category: category,
        title: title,
        description: description,
        evidence: evidence,
      );
      state = state.copyWith(
        complaints: [...state.complaints, complaint],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockUserRepository(api);
});

final userProvider = StateNotifierProvider<UserNotifier, UserState>((ref) {
  final repo = ref.watch(userRepositoryProvider);
  return UserNotifier(repo);
});
