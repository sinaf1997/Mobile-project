// Removed unused import 'dart:convert'

enum ComplaintStatus { pending, inProgress, resolved, rejected }

enum ComplaintCategory {
  infrastructure,
  academic,
  administrative,
  safety,
  hygiene,
  other,
}

class Complaint {
  final String id;
  final String title;
  final String description;
  final ComplaintCategory category;
  ComplaintStatus status;
  final String userId;
  final String userName;
  final DateTime createdAt;
  DateTime updatedAt;
  List<String> attachments;
  List<AdminResponse> responses;
  bool isAnonymous;

  Complaint({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.status = ComplaintStatus.pending,
    required this.userId,
    required this.userName,
    required this.createdAt,
    required this.updatedAt,
    this.attachments = const [],
    this.responses = const [],
    this.isAnonymous = false,
  });

  String get categoryLabel {
    switch (category) {
      case ComplaintCategory.infrastructure:
        return 'Infrastructure';
      case ComplaintCategory.academic:
        return 'Academic';
      case ComplaintCategory.administrative:
        return 'Administrative';
      case ComplaintCategory.safety:
        return 'Safety';
      case ComplaintCategory.hygiene:
        return 'Hygiene';
      case ComplaintCategory.other:
        return 'Other';
    }
  }

  String get statusLabel {
    switch (status) {
      case ComplaintStatus.pending:
        return 'Pending';
      case ComplaintStatus.inProgress:
        return 'In Progress';
      case ComplaintStatus.resolved:
        return 'Resolved';
      case ComplaintStatus.rejected:
        return 'Rejected';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.index,
      'status': status.index,
      'userId': userId,
      'userName': userName,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'attachments': attachments,
      'responses': responses.map((r) => r.toJson()).toList(),
      'isAnonymous': isAnonymous,
    };
  }

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: ComplaintCategory.values[json['category']],
      status: ComplaintStatus.values[json['status']],
      userId: json['userId'],
      userName: json['userName'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      attachments: List<String>.from(json['attachments'] ?? []),
      responses: (json['responses'] as List? ?? [])
          .map((r) => AdminResponse.fromJson(r))
          .toList(),
      isAnonymous: json['isAnonymous'] ?? false,
    );
  }

  Complaint copyWith({
    ComplaintStatus? status,
    List<AdminResponse>? responses,
    DateTime? updatedAt,
  }) {
    return Complaint(
      id: id,
      title: title,
      description: description,
      category: category,
      status: status ?? this.status,
      userId: userId,
      userName: userName,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      attachments: attachments,
      responses: responses ?? this.responses,
      isAnonymous: isAnonymous,
    );
  }
}

class AdminResponse {
  final String id;
  final String adminId;
  final String adminName;
  final String message;
  final DateTime createdAt;
  final ComplaintStatus newStatus;

  AdminResponse({
    required this.id,
    required this.adminId,
    required this.adminName,
    required this.message,
    required this.createdAt,
    required this.newStatus,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'adminId': adminId,
      'adminName': adminName,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
      'newStatus': newStatus.index,
    };
  }

  factory AdminResponse.fromJson(Map<String, dynamic> json) {
    return AdminResponse(
      id: json['id'],
      adminId: json['adminId'],
      adminName: json['adminName'],
      message: json['message'],
      createdAt: DateTime.parse(json['createdAt']),
      newStatus: ComplaintStatus.values[json['newStatus']],
    );
  }
}
