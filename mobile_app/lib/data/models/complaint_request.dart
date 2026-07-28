class CreateComplaintRequest {
  final String complainantId;
  final String complainantType;
  final String? captainId;
  final String? orderId;
  final String category;
  final String? title;
  final String? description;
  final String? evidence;

  const CreateComplaintRequest({
    required this.complainantId,
    required this.complainantType,
    this.captainId,
    this.orderId,
    required this.category,
    this.title,
    this.description,
    this.evidence,
  });

  Map<String, dynamic> toJson() {
    return {
      'complainantId': complainantId,
      'complainantType': complainantType,
      'captainId': captainId,
      'orderId': orderId,
      'category': category,
      'title': title,
      'description': description,
      'evidence': evidence,
    };
  }
}
