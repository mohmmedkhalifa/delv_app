import 'user_model.dart';
import 'captain_model.dart';

class LoginRequest {
  final String phone;
  final String password;
  final String userType;

  const LoginRequest({
    required this.phone,
    required this.password,
    required this.userType,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'password': password,
      'userType': userType,
    };
  }
}

class LoginResponse {
  final String token;
  final UserModel? user;
  final CaptainModel? captain;

  const LoginResponse({
    required this.token,
    this.user,
    this.captain,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    final userType = data['userType'] as String?;
    return LoginResponse(
      token: data['token'] as String? ?? data['accessToken'] as String? ?? data['access_token'] as String? ?? '',
      user: userType == null || userType == 'user'
          ? (data['user'] != null ? UserModel.fromJson(data['user'] as Map<String, dynamic>) : null)
          : null,
      captain: userType == 'captain'
          ? (data['captain'] != null ? CaptainModel.fromJson(data['captain'] as Map<String, dynamic>) : null)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': user?.toJson(),
      'captain': captain?.toJson(),
    };
  }
}

class RegisterCustomerRequest {
  final String fullName;
  final String phone;
  final String password;
  final String? email;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? nationalId;
  final String? nationalIdImage;
  final String? profileImage;

  const RegisterCustomerRequest({
    required this.fullName,
    required this.phone,
    required this.password,
    this.email,
    this.address,
    this.latitude,
    this.longitude,
    this.nationalId,
    this.nationalIdImage,
    this.profileImage,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'password': password,
      'email': email,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'nationalId': nationalId,
      'nationalIdImage': nationalIdImage,
      'profileImage': profileImage,
    };
  }
}

class RegisterCaptainRequest {
  final String fullName;
  final String phone;
  final String password;
  final String? email;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? nationalId;
  final String? nationalIdImage;
  final String vehicleType;
  final String? vehicleModel;
  final String? vehiclePlate;
  final String? vehicleImage;
  final String? vehicleInformation;
  final String? profileImage;

  const RegisterCaptainRequest({
    required this.fullName,
    required this.phone,
    required this.password,
    this.email,
    this.address,
    this.latitude,
    this.longitude,
    this.nationalId,
    this.nationalIdImage,
    required this.vehicleType,
    this.vehicleModel,
    this.vehiclePlate,
    this.vehicleImage,
    this.vehicleInformation,
    this.profileImage,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'password': password,
      'email': email,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'nationalId': nationalId,
      'nationalIdImage': nationalIdImage,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'vehiclePlate': vehiclePlate,
      'vehicleImage': vehicleImage,
      'vehicleInformation': vehicleInformation,
      'profileImage': profileImage,
    };
  }
}
