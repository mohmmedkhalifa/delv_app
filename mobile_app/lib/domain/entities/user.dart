class User {
  final String id;
  final String fullName;
  final String? nationalId;
  final String? nationalIdImage;
  final String phone;
  final String? email;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? profileImage;
  final String? role;
  final String? status;
  final double? rating;
  final int? totalOrders;
  final double? averageRating;

  const User({
    required this.id,
    required this.fullName,
    this.nationalId,
    this.nationalIdImage,
    required this.phone,
    this.email,
    this.address,
    this.latitude,
    this.longitude,
    this.profileImage,
    this.role,
    this.status,
    this.rating,
    this.totalOrders,
    this.averageRating,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String? ?? '',
      fullName: json['fullName'] as String? ?? json['full_name'] as String? ?? '',
      nationalId: json['nationalId'] as String? ?? json['national_id'] as String?,
      nationalIdImage: json['nationalIdImage'] as String? ?? json['national_id_image'] as String?,
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String?,
      address: json['address'] as String?,
      latitude: _parseDouble(json['latitude']),
      longitude: _parseDouble(json['longitude']),
      profileImage: json['profileImage'] as String? ?? json['profile_image'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      rating: _parseDouble(json['rating']),
      totalOrders: _parseInt(json['totalOrders']) ?? _parseInt(json['total_orders']),
      averageRating: _parseDouble(json['averageRating']) ?? _parseDouble(json['average_rating']),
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

  static double? _parseDouble(dynamic v) {
    if (v == null) return null;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v);
    return null;
  }

  static int? _parseInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }

  User copyWith({
    String? id,
    String? fullName,
    String? nationalId,
    String? nationalIdImage,
    String? phone,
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
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      nationalId: nationalId ?? this.nationalId,
      nationalIdImage: nationalIdImage ?? this.nationalIdImage,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      totalOrders: totalOrders ?? this.totalOrders,
      averageRating: averageRating ?? this.averageRating,
    );
  }
}
