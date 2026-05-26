import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/user.dart';

class AuthService {
  static const String _usersKey = 'users';
  static const String _currentUserKey = 'currentUser';
  static const _uuid = Uuid();

  Future<List<AppUser>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_usersKey);
    if (data == null) return [];
    final List<dynamic> list = jsonDecode(data);
    return list.map((e) => AppUser.fromJson(e)).toList();
  }

  Future<void> _saveUsers(List<AppUser> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _usersKey,
      jsonEncode(users.map((u) => u.toJson()).toList()),
    );
  }

  Future<AppUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_currentUserKey);
    if (data == null) return null;
    return AppUser.fromJson(jsonDecode(data));
  }

  Future<AppUser?> login(String email, String password) async {
    // Seed default admin if no users exist
    await _seedDefaults();
    final users = await _getUsers();
    // Simple password check: stored as "email:password" hash simulation
    final prefs = await SharedPreferences.getInstance();
    final pwMap = jsonDecode(prefs.getString('passwords') ?? '{}') as Map;

    final user = users.firstWhere(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
      orElse: () => throw Exception('User not found'),
    );

    final storedPw = pwMap[user.id];
    if (storedPw != password) throw Exception('Incorrect password');

    await prefs.setString(_currentUserKey, jsonEncode(user.toJson()));
    return user;
  }

  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
    String? department,
  }) async {
    final users = await _getUsers();
    final exists = users.any(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
    );
    if (exists) throw Exception('Email already registered');

    final newUser = AppUser(
      id: _uuid.v4(),
      name: name,
      email: email,
      role: UserRole.user,
      department: department,
      createdAt: DateTime.now(),
    );

    users.add(newUser);
    await _saveUsers(users);

    final prefs = await SharedPreferences.getInstance();
    final pwMap = jsonDecode(prefs.getString('passwords') ?? '{}') as Map;
    pwMap[newUser.id] = password;
    await prefs.setString('passwords', jsonEncode(pwMap));
    await prefs.setString(_currentUserKey, jsonEncode(newUser.toJson()));

    return newUser;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  Future<void> _seedDefaults() async {
    final users = await _getUsers();
    if (users.any((u) => u.email == 'admin@university.edu')) return;

    final admin = AppUser(
      id: 'admin-001',
      name: 'System Administrator',
      email: 'admin@university.edu',
      role: UserRole.admin,
      department: 'Administration',
      createdAt: DateTime.now(),
    );

    final demoUser = AppUser(
      id: 'user-001',
      name: 'Demo Student',
      email: 'student@university.edu',
      role: UserRole.user,
      department: 'Computer Science',
      createdAt: DateTime.now(),
    );

    users.addAll([admin, demoUser]);
    await _saveUsers(users);

    final prefs = await SharedPreferences.getInstance();
    final pwMap = {'admin-001': 'admin123', 'user-001': 'student123'};
    await prefs.setString('passwords', jsonEncode(pwMap));
  }

  Future<List<AppUser>> getAllUsers() async {
    return await _getUsers();
  }
}
