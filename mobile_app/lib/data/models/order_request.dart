class CreateOrderRequest {
  final String? customerId;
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
  final double? deliveryFee;

  const CreateOrderRequest({
    this.customerId,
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
    this.deliveryFee,
  });

  Map<String, dynamic> toJson() {
    return {
      'customerId': customerId,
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
      'deliveryFee': deliveryFee,
    };
  }
}

class UpdateOrderStatusRequest {
  final String status;
  final String? cancelReason;
  final int? rating;
  final String? review;

  const UpdateOrderStatusRequest({
    required this.status,
    this.cancelReason,
    this.rating,
    this.review,
  });

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'cancelReason': cancelReason,
      'rating': rating,
      'review': review,
    };
  }
}

class CancelOrderRequest {
  final String reason;

  const CancelOrderRequest({required this.reason});

  Map<String, dynamic> toJson() {
    return {
      'reason': reason,
    };
  }
}
