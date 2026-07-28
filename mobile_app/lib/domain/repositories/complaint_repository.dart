import '../entities/complaint.dart';

abstract class ComplaintRepository {
  Future<Complaint> createComplaint({
    required String complainantId,
    required String complainantType,
    String? captainId,
    String? orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  });
  Future<List<Complaint>> getMyComplaints();
  Future<Complaint> getComplaintById(String id);
}
