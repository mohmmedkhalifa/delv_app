class Order {
  final String id;
  final String customerId;
  final String? captainId;
  final String? status;
  final double? pickupLatitude;
  final double? pickupLongitude;
  final String? pickupAddress;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final String? deliveryAddress;
  final String? itemDescription;
  final double? itemWeight;
  final double? itemValue;
  final String? pickupInstructions;
  final String? deliveryInstructions;
  final String? mapsInstructions;
  final double? totalPrice;
  final double? deliveryFee;
  final double? distance;
  final int? duration;
  final String? notes;
  final String? cancelReason;
  final int? rating;
  final String? review;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Order({
    required this.id,
    required this.customerId,
    this.captainId,
    this.status,
    this.pickupLatitude,
    this.pickupLongitude,
    this.pickupAddress,
    this.deliveryLatitude,
    this.deliveryLongitude,
    this.deliveryAddress,
    this.itemDescription,
    this.itemWeight,
    this.itemValue,
    this.pickupInstructions,
    this.deliveryInstructions,
    this.mapsInstructions,
    this.totalPrice,
    this.deliveryFee,
    this.distance,
    this.duration,
    this.notes,
    this.cancelReason,
    this.rating,
    this.review,
    this.createdAt,
    this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String? ?? '',
      customerId: json['customerId'] as String? ?? json['customer_id'] as String? ?? '',
      captainId: json['captainId'] as String? ?? json['captain_id'] as String?,
      status: json['status'] as String?,
      pickupLatitude: (json['pickupLatitude'] as num?)?.toDouble() ?? (json['pickup_latitude'] as num?)?.toDouble(),
      pickupLongitude: (json['pickupLongitude'] as num?)?.toDouble() ?? (json['pickup_longitude'] as num?)?.toDouble(),
      pickupAddress: json['pickupAddress'] as String? ?? json['pickup_address'] as String?,
      deliveryLatitude: (json['deliveryLatitude'] as num?)?.toDouble() ?? (json['delivery_latitude'] as num?)?.toDouble(),
      deliveryLongitude: (json['deliveryLongitude'] as num?)?.toDouble() ?? (json['delivery_longitude'] as num?)?.toDouble(),
      deliveryAddress: json['deliveryAddress'] as String? ?? json['delivery_address'] as String?,
      itemDescription: json['itemDescription'] as String? ?? json['item_description'] as String?,
      itemWeight: (json['itemWeight'] as num?)?.toDouble() ?? (json['item_weight'] as num?)?.toDouble(),
      itemValue: (json['itemValue'] as num?)?.toDouble() ?? (json['item_value'] as num?)?.toDouble(),
      pickupInstructions: json['pickupInstructions'] as String? ?? json['pickup_instructions'] as String?,
      deliveryInstructions: json['deliveryInstructions'] as String? ?? json['delivery_instructions'] as String?,
      mapsInstructions: json['mapsInstructions'] as String? ?? json['maps_instructions'] as String?,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? (json['total_price'] as num?)?.toDouble(),
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? (json['delivery_fee'] as num?)?.toDouble(),
      distance: (json['distance'] as num?)?.toDouble(),
      duration: json['duration'] as int?,
      notes: json['notes'] as String?,
      cancelReason: json['cancelReason'] as String? ?? json['cancel_reason'] as String?,
      rating: json['rating'] as int?,
      review: json['review'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String)
              : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : json['updated_at'] != null
              ? DateTime.parse(json['updated_at'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'captainId': captainId,
      'status': status,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'pickupAddress': pickupAddress,
      'deliveryLatitude': deliveryLatitude,
      'deliveryLongitude': deliveryLongitude,
      'deliveryAddress': deliveryAddress,
      'itemDescription': itemDescription,
      'itemWeight': itemWeight,
      'itemValue': itemValue,
      'pickupInstructions': pickupInstructions,
      'deliveryInstructions': deliveryInstructions,
      'mapsInstructions': mapsInstructions,
      'totalPrice': totalPrice,
      'deliveryFee': deliveryFee,
      'distance': distance,
      'duration': duration,
      'notes': notes,
      'cancelReason': cancelReason,
      'rating': rating,
      'review': review,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Order copyWith({
    String? id,
    String? customerId,
    String? captainId,
    String? status,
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
    double? totalPrice,
    double? deliveryFee,
    double? distance,
    int? duration,
    String? notes,
    String? cancelReason,
    int? rating,
    String? review,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Order(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      captainId: captainId ?? this.captainId,
      status: status ?? this.status,
      pickupLatitude: pickupLatitude ?? this.pickupLatitude,
      pickupLongitude: pickupLongitude ?? this.pickupLongitude,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      deliveryLatitude: deliveryLatitude ?? this.deliveryLatitude,
      deliveryLongitude: deliveryLongitude ?? this.deliveryLongitude,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      itemDescription: itemDescription ?? this.itemDescription,
      itemWeight: itemWeight ?? this.itemWeight,
      itemValue: itemValue ?? this.itemValue,
      pickupInstructions: pickupInstructions ?? this.pickupInstructions,
      deliveryInstructions: deliveryInstructions ?? this.deliveryInstructions,
      mapsInstructions: mapsInstructions ?? this.mapsInstructions,
      totalPrice: totalPrice ?? this.totalPrice,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      distance: distance ?? this.distance,
      duration: duration ?? this.duration,
      notes: notes ?? this.notes,
      cancelReason: cancelReason ?? this.cancelReason,
      rating: rating ?? this.rating,
      review: review ?? this.review,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
