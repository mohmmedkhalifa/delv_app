import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/complaint_model.dart';
import '../../models/complaint_request.dart';
import '../../models/api_response.dart';

class ComplaintRemoteDataSource {
  final ApiClient _apiClient;

  ComplaintRemoteDataSource(this._apiClient);

  Future<ComplaintModel> createComplaint(CreateComplaintRequest request) async {
    try {
      final response = await _apiClient.post('/complaints', data: request.toJson());
      final apiResponse = ApiResponse<ComplaintModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => ComplaintModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Failed to create complaint');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<ComplaintModel>> getMyComplaints() async {
    try {
      final response = await _apiClient.get('/complaints');
      final apiResponse = PaginatedResponse<ComplaintModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => ComplaintModel.fromJson(data as Map<String, dynamic>),
      );
      return apiResponse.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ComplaintModel> getComplaintById(String id) async {
    try {
      final response = await _apiClient.get('/complaints/$id');
      final apiResponse = ApiResponse<ComplaintModel>.fromJson(
        response.data as Map<String, dynamic>,
        (data) => ComplaintModel.fromJson(data as Map<String, dynamic>),
      );
      if (apiResponse.data == null) throw Exception('Complaint not found');
      return apiResponse.data!;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    final message = e.response?.data is Map
        ? (e.response!.data as Map)['message'] as String? ?? e.message
        : e.message;
    return Exception(message ?? 'An unexpected error occurred');
  }
}
