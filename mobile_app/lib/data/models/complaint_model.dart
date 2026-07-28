import '../../domain/entities/complaint.dart';

class ComplaintModel extends Complaint {
  ComplaintModel({
    required String id,
    required String complainantId,
    required String complainantType,
    String? captainId,
    String? orderId,
    String? category,
    String? title,
    String? description,
    String? evidence,
    String? status,
    String? resolutionNotes,
    DateTime? createdAt,
  }) : super(
          id: id,
          complainantId: complainantId,
          complainantType: complainantType,
          captainId: captainId,
          orderId: orderId,
          category: category,
          title: title,
          description: description,
          evidence: evidence,
          status: status,
          resolutionNotes: resolutionNotes,
          createdAt: createdAt,
        );

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      id: json['id'] as String,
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

  Complaint toEntity() {
    return Complaint(
      id: id,
      complainantId: complainantId,
      complainantType: complainantType,
      captainId: captainId,
      orderId: orderId,
      category: category,
      title: title,
      description: description,
      evidence: evidence,
      status: status,
      resolutionNotes: resolutionNotes,
      createdAt: createdAt,
    );
  }

  factory ComplaintModel.fromEntity(Complaint entity) {
    return ComplaintModel(
      id: entity.id,
      complainantId: entity.complainantId,
      complainantType: entity.complainantType,
      captainId: entity.captainId,
      orderId: entity.orderId,
      category: entity.category,
      title: entity.title,
      description: entity.description,
      evidence: entity.evidence,
      status: entity.status,
      resolutionNotes: entity.resolutionNotes,
      createdAt: entity.createdAt,
    );
  }
}
