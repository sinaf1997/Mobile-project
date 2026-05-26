import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/complaint.dart';
import '../services/auth_service.dart';
import '../services/complaint_service.dart';

class AppProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final ComplaintService _complaintService = ComplaintService();

  AppUser? _currentUser;
  List<Complaint> _complaints = [];
  bool _isLoading = false;
  String? _error;
  Map<String, int> _stats = {};

  AppUser? get currentUser => _currentUser;
  List<Complaint> get complaints => _complaints;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, int> get stats => _stats;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  Future<void> init() async {
    _currentUser = await _authService.getCurrentUser();
    if (_currentUser != null) {
      await loadComplaints();
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _error = null;
    try {
      _currentUser = await _authService.login(email, password);
      await loadComplaints();
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    String? department,
  }) async {
    _setLoading(true);
    _error = null;
    try {
      _currentUser = await _authService.register(
        name: name,
        email: email,
        password: password,
        department: department,
      );
      await loadComplaints();
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    _complaints = [];
    _stats = {};
    notifyListeners();
  }

  Future<void> loadComplaints() async {
    if (_currentUser == null) return;
    _setLoading(true);
    try {
      if (_currentUser!.isAdmin) {
        _complaints = await _complaintService.getAllComplaints();
      } else {
        _complaints =
            await _complaintService.getComplaintsByUser(_currentUser!.id);
      }
      _stats = await _complaintService.getStatistics();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> submitComplaint({
    required String title,
    required String description,
    required ComplaintCategory category,
    bool isAnonymous = false,
  }) async {
    if (_currentUser == null) return false;
    _setLoading(true);
    _error = null;
    try {
      await _complaintService.submitComplaint(
        title: title,
        description: description,
        category: category,
        userId: _currentUser!.id,
        userName: _currentUser!.name,
        isAnonymous: isAnonymous,
      );
      await loadComplaints();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> respondToComplaint({
    required String complaintId,
    required ComplaintStatus newStatus,
    required String message,
  }) async {
    if (_currentUser == null || !_currentUser!.isAdmin) return false;
    _setLoading(true);
    _error = null;
    try {
      await _complaintService.updateStatus(
        complaintId: complaintId,
        newStatus: newStatus,
        adminId: _currentUser!.id,
        adminName: _currentUser!.name,
        responseMessage: message,
      );
      await loadComplaints();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteComplaint(String id) async {
    await _complaintService.deleteComplaint(id);
    await loadComplaints();
  }

  List<Complaint> getFilteredComplaints({
    ComplaintStatus? status,
    ComplaintCategory? category,
    String? searchQuery,
  }) {
    return _complaints.where((c) {
      if (status != null && c.status != status) return false;
      if (category != null && c.category != category) return false;
      if (searchQuery != null && searchQuery.isNotEmpty) {
        final q = searchQuery.toLowerCase();
        if (!c.title.toLowerCase().contains(q) &&
            !c.description.toLowerCase().contains(q)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
