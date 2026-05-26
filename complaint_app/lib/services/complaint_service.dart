import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/complaint.dart';

class ComplaintService {
  static const String _complaintsKey = 'complaints';
  static const _uuid = Uuid();

  Future<List<Complaint>> getAllComplaints() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_complaintsKey);
    if (data == null) return [];
    final List<dynamic> list = jsonDecode(data);
    final complaints = list.map((e) => Complaint.fromJson(e)).toList();
    complaints.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return complaints;
  }

  Future<List<Complaint>> getComplaintsByUser(String userId) async {
    final all = await getAllComplaints();
    return all.where((c) => c.userId == userId).toList();
  }

  Future<Complaint?> getComplaintById(String id) async {
    final all = await getAllComplaints();
    try {
      return all.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<Complaint> submitComplaint({
    required String title,
    required String description,
    required ComplaintCategory category,
    required String userId,
    required String userName,
    List<String> attachments = const [],
    bool isAnonymous = false,
  }) async {
    final complaint = Complaint(
      id: _uuid.v4(),
      title: title,
      description: description,
      category: category,
      userId: userId,
      userName: isAnonymous ? 'Anonymous' : userName,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      attachments: attachments,
      responses: [],
      isAnonymous: isAnonymous,
    );

    final all = await getAllComplaints();
    all.insert(0, complaint);
    await _saveComplaints(all);
    return complaint;
  }

  Future<Complaint> updateStatus({
    required String complaintId,
    required ComplaintStatus newStatus,
    required String adminId,
    required String adminName,
    required String responseMessage,
  }) async {
    final all = await getAllComplaints();
    final idx = all.indexWhere((c) => c.id == complaintId);
    if (idx == -1) throw Exception('Complaint not found');

    final response = AdminResponse(
      id: _uuid.v4(),
      adminId: adminId,
      adminName: adminName,
      message: responseMessage,
      createdAt: DateTime.now(),
      newStatus: newStatus,
    );

    final updated = all[idx].copyWith(
      status: newStatus,
      responses: [...all[idx].responses, response],
      updatedAt: DateTime.now(),
    );

    all[idx] = updated;
    await _saveComplaints(all);
    return updated;
  }

  Future<void> deleteComplaint(String id) async {
    final all = await getAllComplaints();
    all.removeWhere((c) => c.id == id);
    await _saveComplaints(all);
  }

  Future<Map<String, int>> getStatistics() async {
    final all = await getAllComplaints();
    return {
      'total': all.length,
      'pending': all.where((c) => c.status == ComplaintStatus.pending).length,
      'inProgress':
          all.where((c) => c.status == ComplaintStatus.inProgress).length,
      'resolved': all.where((c) => c.status == ComplaintStatus.resolved).length,
      'rejected': all.where((c) => c.status == ComplaintStatus.rejected).length,
    };
  }

  Future<void> _saveComplaints(List<Complaint> complaints) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _complaintsKey,
      jsonEncode(complaints.map((c) => c.toJson()).toList()),
    );
  }

  Future<void> seedSampleData(String userId, String userName) async {
    final existing = await getComplaintsByUser(userId);
    if (existing.isNotEmpty) return;

    final samples = [
      {
        'title': 'Broken AC in Room 201',
        'description':
            'The air conditioner in classroom 201 has been broken for 2 weeks. Students are uncomfortable during lectures especially in the afternoon.',
        'category': ComplaintCategory.infrastructure,
      },
      {
        'title': 'Library closes too early',
        'description':
            'The library closes at 6 PM which is not enough for students who have evening classes. We need extended hours at least until 9 PM.',
        'category': ComplaintCategory.academic,
      },
      {
        'title': 'Unclean restrooms in Block C',
        'description':
            'The restrooms in Block C are rarely cleaned. This is a serious hygiene concern for all students and staff.',
        'category': ComplaintCategory.hygiene,
      },
    ];

    for (final s in samples) {
      await submitComplaint(
        title: s['title'] as String,
        description: s['description'] as String,
        category: s['category'] as ComplaintCategory,
        userId: userId,
        userName: userName,
      );
    }
  }
}
