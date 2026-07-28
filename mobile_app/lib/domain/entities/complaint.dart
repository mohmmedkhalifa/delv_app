class Complaint {
  final String id;
  final String complainantId;
  final String complainantType;
  final String? captainId;
  final String? orderId;
  final String? category;
  final String? title;
  final String? description;
  final String? evidence;
  final String? status;
  final String? resolutionNotes;
  final DateTime? createdAt;

  const Complaint({
    required this.id,
    required this.complainantId,
    required this.complainantType,
    this.captainId,
    this.orderId,
    this.category,
    this.title,
    this.description,
    this.evidence,
    this.status,
    this.resolutionNotes,
    this.createdAt,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'] as String? ?? '',
      complainantId: json['complainantId'] as String? ?? json['complainant_id'] as String? ?? '',
      complainantType: json['complainantType'] as String? ?? json['complainant_type'] as String? ?? '',
      captainId: json['captainId'] as String? ?? json['captain_id'] as String?,
      orderId: json['orderId'] as String? ?? json['order_id'] as String?,
      category: json['category'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      evidence: json['evidence'] as String?,
      status: json['status'] as String?,
      resolutionNotes: json['resolutionNotes'] as String? ?? json['resolution_notes'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'complainantId': complainantId,
      'complainantType': complainantType,
      'captainId': captainId,
      'orderId': orderId,
      'category': category,
      'title': title,
      'description': description,
      'evidence': evidence,
      'status': status,
      'resolutionNotes': resolutionNotes,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  Complaint copyWith({
    String? id,
    String? complainantId,
    String? complainantType,
    String? captainId,
    String? orderId,
    String? category,
    String? title,
    String? description,
    String? evidence,
    String? status,
    String? resolutionNotes,
    DateTime? createdAt,
  }) {
    return Complaint(
      id: id ?? this.id,
      complainantId: complainantId ?? this.complainantId,
      complainantType: complainantType ?? this.complainantType,
      captainId: captainId ?? this.captainId,
      orderId: orderId ?? this.orderId,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      evidence: evidence ?? this.evidence,
      status: status ?? this.status,
      resolutionNotes: resolutionNotes ?? this.resolutionNotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
