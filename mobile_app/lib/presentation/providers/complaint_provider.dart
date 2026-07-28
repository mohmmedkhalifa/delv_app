import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/complaint.dart';
import '../../domain/repositories/complaint_repository.dart';

class _MockComplaintRepository implements ComplaintRepository {
  final ApiClient _api;

  _MockComplaintRepository(this._api);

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
    final response = await _api.post('/complaints', data: {
      'complainantId': complainantId,
      'complainantType': complainantType,
      if (captainId != null) 'captainId': captainId,
      if (orderId != null) 'orderId': orderId,
      'category': category,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (evidence != null) 'evidence': evidence,
    });
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Complaint.fromJson(body as Map<String, dynamic>);
  }

  @override
  Future<List<Complaint>> getMyComplaints() async {
    final response = await _api.get('/complaints/my-complaints');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    final list = body is List<dynamic> ? body : <dynamic>[];
    return list
        .map((e) => Complaint.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Complaint> getComplaintById(String id) async {
    final response = await _api.get('/complaints/$id');
    final body = response.data is Map<String, dynamic>
        ? (response.data as Map<String, dynamic>)['data'] ?? response.data
        : response.data;
    return Complaint.fromJson(body as Map<String, dynamic>);
  }
}

class ComplaintState {
  final List<Complaint> complaints;
  final bool isLoading;
  final String? error;

  ComplaintState({
    this.complaints = const [],
    this.isLoading = false,
    this.error,
  });

  ComplaintState copyWith({
    List<Complaint>? complaints,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      ComplaintState(
        complaints: complaints ?? this.complaints,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
      );
}

class ComplaintNotifier extends StateNotifier<ComplaintState> {
  final ComplaintRepository _complaintRepository;

  ComplaintNotifier(this._complaintRepository) : super(ComplaintState());

  Future<void> getComplaints() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final complaints = await _complaintRepository.getMyComplaints();
      state = state.copyWith(complaints: complaints, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> createComplaint({
    required String complainantId,
    required String complainantType,
    String? captainId,
    String? orderId,
    required String category,
    String? title,
    String? description,
    String? evidence,
  }) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final complaint = await _complaintRepository.createComplaint(
        complainantId: complainantId,
        complainantType: complainantType,
        captainId: captainId,
        orderId: orderId,
        category: category,
        title: title,
        description: description,
        evidence: evidence,
      );
      state = state.copyWith(
        complaints: [...state.complaints, complaint],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getComplaintById(String id) async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      await _complaintRepository.getComplaintById(id);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }
}

final complaintRepositoryProvider = Provider<ComplaintRepository>((ref) {
  final api = ref.watch(apiClientProvider);
  return _MockComplaintRepository(api);
});

final complaintProvider =
    StateNotifierProvider<ComplaintNotifier, ComplaintState>((ref) {
  final repo = ref.watch(complaintRepositoryProvider);
  return ComplaintNotifier(repo);
});
