import '../../domain/entities/user.dart';
import '../../domain/entities/captain.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';
import '../datasources/local/auth_local_datasource.dart';
import '../models/auth_request.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<({User? user, Captain? captain, String token})> login({
    required String phone,
    required String password,
    required String userType,
  }) async {
    final request = LoginRequest(phone: phone, password: password, userType: userType);
    final response = await _remoteDataSource.login(request);

    await _localDataSource.saveToken(response.token);
    await _localDataSource.saveUserType(userType);
    await _localDataSource.setLoggedIn(true);

    if (response.user != null) {
      await _localDataSource.saveUserData(response.user!);
    }
    if (response.captain != null) {
      await _localDataSource.saveCaptainData(response.captain!);
    }

    return (
      user: response.user?.toEntity(),
      captain: response.captain?.toEntity(),
      token: response.token,
    );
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
    final request = RegisterCustomerRequest(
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
    final userModel = await _remoteDataSource.registerCustomer(request);
    return userModel.toEntity();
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
    final request = RegisterCaptainRequest(
      fullName: fullName,
      phone: phone,
      password: password,
      email: email,
      address: address,
      latitude: latitude,
      longitude: longitude,
      nationalId: nationalId,
      nationalIdImage: nationalIdImage,
      vehicleType: vehicleType,
      vehicleModel: vehicleModel,
      vehiclePlate: vehiclePlate,
      vehicleImage: vehicleImage,
      vehicleInformation: vehicleInformation,
      profileImage: profileImage,
    );
    final captainModel = await _remoteDataSource.registerCaptain(request);
    return captainModel.toEntity();
  }

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();
    } catch (_) {
      // Proceed with local logout even if remote call fails
    }
    await _localDataSource.clearAll();
  }

  @override
  Future<bool> verifyToken() async {
    return _remoteDataSource.verifyToken();
  }

  @override
  Future<String?> getToken() async {
    return _localDataSource.getToken();
  }

  @override
  Future<bool> isLoggedIn() async {
    return _localDataSource.isLoggedIn();
  }
}
