import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_constants.dart';
import '../../core/storage/local_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/captain.dart';
import '../../domain/repositories/auth_repository.dart';

class _MockAuthRepository implements AuthRepository {
  final ApiClient _api;
  final LocalStorage _localStorage;

  _MockAuthRepository(this._api, this._localStorage);

  @override
  Future<({User? user, Captain? captain, String token})> login({
    required String phone,
    required String password,
    required String userType,
  }) async {
    final path = userType == 'captain' ? ApiConstants.captainsLogin : ApiConstants.usersLogin;
    final response = await _api.post(path, data: {
      'phone': phone,
      'password': password,
    });
    final data = response.data as Map<String, dynamic>? ?? {};
    final body = data['data'] as Map<String, dynamic>? ?? data;
    final token = body['token'] as String?;
    if (token == null || token.isEmpty) {
      throw Exception('فشل تسجيل الدخول: لم يتم استلام رمز المصادقة');
    }
    await _api.setToken(token);
    await _localStorage.setLoggedIn(true);
    await _localStorage.setUserType(userType);
    User? user;
    Captain? captain;
    if (userType == 'captain') {
      captain = body['captain'] != null
          ? Captain.fromJson(body['captain'] as Map<String, dynamic>)
          : null;
    } else {
      user = body['user'] != null
          ? User.fromJson(body['user'] as Map<String, dynamic>)
          : null;
    }
    return (user: user, captain: captain, token: token);
  }

  @override
  Future<User> registerCustomer({
    required String fullName,
    required String phone,
    required String password,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? nationalId,
    String? nationalIdImage,
    String? profileImage,
  }) async {
    final response = await _api.post(ApiConstants.usersRegister, data: {
      'fullName': fullName,
      'phone': phone,
      'password': password,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (nationalId != null) 'nationalId': nationalId,
      if (nationalIdImage != null) 'nationalIdImage': nationalIdImage,
      if (profileImage != null) 'profileImage': profileImage,
    });
    final data = response.data as Map<String, dynamic>;
    final body = data['data'] as Map<String, dynamic>? ?? data;
    final userData = body['user'] as Map<String, dynamic>? ?? body;
    return User.fromJson(userData);
  }

  @override
  Future<Captain> registerCaptain({
    required String fullName,
    required String phone,
    required String password,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? nationalId,
    String? nationalIdImage,
    required String vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? vehicleImage,
    String? vehicleInformation,
    String? profileImage,
  }) async {
    final response = await _api.post(ApiConstants.captainsRegister, data: {
      'fullName': fullName,
      'phone': phone,
      'password': password,
      'vehicleType': vehicleType,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (nationalId != null) 'nationalId': nationalId,
      if (nationalIdImage != null) 'nationalIdImage': nationalIdImage,
      if (vehicleModel != null) 'vehicleModel': vehicleModel,
      if (vehiclePlate != null) 'vehiclePlate': vehiclePlate,
      if (vehicleImage != null) 'vehicleImage': vehicleImage,
      if (vehicleInformation != null) 'vehicleInformation': vehicleInformation,
      if (profileImage != null) 'profileImage': profileImage,
    });
    final data = response.data as Map<String, dynamic>;
    final body = data['data'] as Map<String, dynamic>? ?? data;
    final captainData = body['captain'] as Map<String, dynamic>? ?? body;
    return Captain.fromJson(captainData);
  }

  @override
  Future<void> logout() async {
    try {
      await _api.post('${ApiConstants.apiPrefix}/auth/logout');
    } catch (_) {}
    await _api.clearToken();
    await _localStorage.setLoggedIn(false);
    await _localStorage.setUserType('');
  }

  @override
  Future<bool> verifyToken() async {
    try {
      final response = await _api.get(ApiConstants.authVerify);
      final data = response.data as Map<String, dynamic>;
      final body = data['data'] as Map<String, dynamic>? ?? data;
      return body['success'] as bool? ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String?> getToken() => _api.getToken();

  @override
  Future<bool> isLoggedIn() => _localStorage.isLoggedIn();
}

class AuthState {
  final User? user;
  final Captain? captain;
  final bool isAuthenticated;
  final String? userType;
  final bool isLoading;
  final String? error;

  AuthState({
    this.user,
    this.captain,
    this.isAuthenticated = false,
    this.userType,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    User? user,
    Captain? captain,
    bool? isAuthenticated,
    String? userType,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      AuthState(
        user: user ?? this.user,
        captain: captain ?? this.captain,
        isAuthenticated: isAuthenticated ?? this.isAuthenticated,
        userType: userType ?? this.userType,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
      );
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;

  AuthNotifier(this._authRepository) : super(AuthState());

  static String _extractError(dynamic e) {
    if (e is DioException) return e.message ?? 'حدث خطأ غير متوقع';
    return e.toString();
  }

  Future<void> login(String phone, String password, String userType) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final result = await _authRepository.login(
        phone: phone,
        password: password,
        userType: userType,
      );
      state = state.copyWith(
        user: result.user,
        captain: result.captain,
        isAuthenticated: true,
        userType: userType,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _extractError(e));
    }
  }

  Future<void> registerCustomer({
    required String fullName,
    required String phone,
    required String password,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? nationalId,
    String? nationalIdImage,
    String? profileImage,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final user = await _authRepository.registerCustomer(
        fullName: fullName,
        phone: phone,
        password: password,
        email: email,
        address: address,
        latitude: latitude,
        longitude: longitude,
        nationalId: nationalId,
        nationalIdImage: nationalIdImage,
        profileImage: profileImage,
      );
      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        userType: 'customer',
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _extractError(e));
    }
  }

  Future<void> registerCaptain({
    required String fullName,
    required String phone,
    required String password,
    required String vehicleType,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? nationalId,
    String? nationalIdImage,
    String? vehicleModel,
    String? vehiclePlate,
    String? vehicleImage,
    String? vehicleInformation,
    String? profileImage,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final captain = await _authRepository.registerCaptain(
        fullName: fullName,
        phone: phone,
        password: password,
        vehicleType: vehicleType,
        email: email,
        address: address,
        latitude: latitude,
        longitude: longitude,
        nationalId: nationalId,
        nationalIdImage: nationalIdImage,
        vehicleModel: vehicleModel,
        vehiclePlate: vehiclePlate,
        vehicleImage: vehicleImage,
        vehicleInformation: vehicleInformation,
        profileImage: profileImage,
      );
      state = state.copyWith(
        captain: captain,
        isAuthenticated: true,
        userType: 'captain',
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _extractError(e));
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    try {
      await _authRepository.logout();
    } catch (_) {}
    state = AuthState();
  }

  Future<void> checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    try {
      final token = await _authRepository.getToken();
      if (token == null) {
        state = state.copyWith(isAuthenticated: false, isLoading: false);
        return;
      }
      state = state.copyWith(
        isAuthenticated: true,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _extractError(e));
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  final localStorage = ref.watch(localStorageProvider);
  return _MockAuthRepository(api, localStorage);
});

final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthNotifier(repo);
});
