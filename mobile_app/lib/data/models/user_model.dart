import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required String id,
    required String fullName,
    String? nationalId,
    String? nationalIdImage,
    required String phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? profileImage,
    String? role,
    String? status,
    double? rating,
    int? totalOrders,
    double? averageRating,
  }) : super(
          id: id,
          fullName: fullName,
          nationalId: nationalId,
          nationalIdImage: nationalIdImage,
          phone: phone,
          email: email,
          address: address,
          latitude: latitude,
          longitude: longitude,
          profileImage: profileImage,
          role: role,
          status: status,
          rating: rating,
          totalOrders: totalOrders,
          averageRating: averageRating,
        );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String? ?? json['full_name'] as String? ?? '',
      nationalId: json['nationalId'] as String? ?? json['national_id'] as String?,
      nationalIdImage: json['nationalIdImage'] as String? ?? json['national_id_image'] as String?,
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String?,
      address: json['address'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      profileImage: json['profileImage'] as String? ?? json['profile_image'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      totalOrders: json['totalOrders'] as int? ?? json['total_orders'] as int?,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? json['average_rating'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'nationalId': nationalId,
      'nationalIdImage': nationalIdImage,
      'phone': phone,
      'email': email,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'profileImage': profileImage,
      'role': role,
      'status': status,
      'rating': rating,
      'totalOrders': totalOrders,
      'averageRating': averageRating,
    };
  }

  User toEntity() {
    return User(
      id: id,
      fullName: fullName,
      nationalId: nationalId,
      nationalIdImage: nationalIdImage,
      phone: phone,
      email: email,
      address: address,
      latitude: latitude,
      longitude: longitude,
      profileImage: profileImage,
      role: role,
      status: status,
      rating: rating,
      totalOrders: totalOrders,
      averageRating: averageRating,
    );
  }

  factory UserModel.fromEntity(User entity) {
    return UserModel(
      id: entity.id,
      fullName: entity.fullName,
      nationalId: entity.nationalId,
      nationalIdImage: entity.nationalIdImage,
      phone: entity.phone,
      email: entity.email,
      address: entity.address,
      latitude: entity.latitude,
      longitude: entity.longitude,
      profileImage: entity.profileImage,
      role: entity.role,
      status: entity.status,
      rating: entity.rating,
      totalOrders: entity.totalOrders,
      averageRating: entity.averageRating,
    );
  }
}
