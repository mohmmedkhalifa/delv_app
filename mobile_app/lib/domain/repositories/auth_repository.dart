import '../entities/user.dart';
import '../entities/captain.dart';

abstract class AuthRepository {
  Future<({User? user, Captain? captain, String token})> login({
    required String phone,
    required String password,
    required String userType,
  });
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
  });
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
  });
  Future<void> logout();
  Future<bool> verifyToken();
  Future<String?> getToken();
  Future<bool> isLoggedIn();
}
