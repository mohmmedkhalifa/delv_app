import '../../domain/entities/complaint.dart';
import '../../domain/repositories/complaint_repository.dart';
import '../datasources/remote/complaint_remote_datasource.dart';
import '../models/complaint_request.dart';

class ComplaintRepositoryImpl implements ComplaintRepository {
  final ComplaintRemoteDataSource _remoteDataSource;

  ComplaintRepositoryImpl(this._remoteDataSource);

  @override
  Future<Complaint> createComplaint({
    required String complainantId,
    required String complainantType,
    String? captainId,
    String? orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  }) async {
    final request = CreateComplaintRequest(
      complainantId: complainantId,
      complainantType: complainantType,
      captainId: captainId,
      orderId: orderId,
      category: category,
      title: title,
      description: description,
      evidence: evidence,
    );
    final complaintModel = await _remoteDataSource.createComplaint(request);
    return complaintModel.toEntity();
  }

  @override
  Future<List<Complaint>> getMyComplaints() async {
    final models = await _remoteDataSource.getMyComplaints();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Complaint> getComplaintById(String id) async {
    final complaintModel = await _remoteDataSource.getComplaintById(id);
    return complaintModel.toEntity();
  }
}
