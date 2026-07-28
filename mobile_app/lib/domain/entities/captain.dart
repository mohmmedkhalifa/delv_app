class Captain {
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
  final String? vehicleType;
  final String? vehicleModel;
  final String? vehiclePlate;
  final String? vehicleImage;
  final String? vehicleInformation;
  final String? status;
  final double? rating;
  final int? totalOrders;
  final int? completedOrders;
  final double? averageRating;
  final double? commissionRate;
  final bool? available;
  final bool? isSubscribed;
  final DateTime? subscriptionExpiresAt;

  const Captain({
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
    this.vehicleType,
    this.vehicleModel,
    this.vehiclePlate,
    this.vehicleImage,
    this.vehicleInformation,
    this.status,
    this.rating,
    this.totalOrders,
    this.completedOrders,
    this.averageRating,
    this.commissionRate,
    this.available,
    this.isSubscribed,
    this.subscriptionExpiresAt,
  });

  factory Captain.fromJson(Map<String, dynamic> json) {
    return Captain(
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
      vehicleType: json['vehicleType'] as String? ?? json['vehicle_type'] as String?,
      vehicleModel: json['vehicleModel'] as String? ?? json['vehicle_model'] as String?,
      vehiclePlate: json['vehiclePlate'] as String? ?? json['vehicle_plate'] as String?,
      vehicleImage: json['vehicleImage'] as String? ?? json['vehicle_image'] as String?,
      vehicleInformation: json['vehicleInformation'] as String? ?? json['vehicle_information'] as String?,
      status: json['status'] as String?,
      rating: _parseDouble(json['rating']),
      totalOrders: _parseInt(json['totalOrders']) ?? _parseInt(json['total_orders']),
      completedOrders: _parseInt(json['completedOrders']) ?? _parseInt(json['completed_orders']),
      averageRating: _parseDouble(json['averageRating']) ?? _parseDouble(json['average_rating']),
      commissionRate: _parseDouble(json['commissionRate']) ?? _parseDouble(json['commission_rate']),
      available: json['available'] as bool?,
      isSubscribed: json['isSubscribed'] as bool? ?? json['is_subscribed'] as bool?,
      subscriptionExpiresAt: json['subscriptionExpiresAt'] != null
          ? DateTime.parse(json['subscriptionExpiresAt'] as String)
          : json['subscription_expires_at'] != null
              ? DateTime.parse(json['subscription_expires_at'] as String)
              : null,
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
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'vehiclePlate': vehiclePlate,
      'vehicleImage': vehicleImage,
      'vehicleInformation': vehicleInformation,
      'status': status,
      'rating': rating,
      'totalOrders': totalOrders,
      'completedOrders': completedOrders,
      'averageRating': averageRating,
      'commissionRate': commissionRate,
      'available': available,
      'isSubscribed': isSubscribed,
      'subscriptionExpiresAt': subscriptionExpiresAt?.toIso8601String(),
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

  Captain copyWith({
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
    String? vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? vehicleImage,
    String? vehicleInformation,
    String? status,
    double? rating,
    int? totalOrders,
    int? completedOrders,
    double? averageRating,
    double? commissionRate,
    bool? available,
    bool? isSubscribed,
    DateTime? subscriptionExpiresAt,
  }) {
    return Captain(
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
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehiclePlate: vehiclePlate ?? this.vehiclePlate,
      vehicleImage: vehicleImage ?? this.vehicleImage,
      vehicleInformation: vehicleInformation ?? this.vehicleInformation,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      totalOrders: totalOrders ?? this.totalOrders,
      completedOrders: completedOrders ?? this.completedOrders,
      averageRating: averageRating ?? this.averageRating,
      commissionRate: commissionRate ?? this.commissionRate,
      available: available ?? this.available,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      subscriptionExpiresAt: subscriptionExpiresAt ?? this.subscriptionExpiresAt,
    );
  }
}
