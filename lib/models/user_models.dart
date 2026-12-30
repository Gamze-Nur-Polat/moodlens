import 'parse.dart';

class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.roleId,
    required this.isActive,
    required this.createdAt,
  });

  final String id;
  final String email;
  final String displayName;
  final String roleId;
  final bool isActive;
  final DateTime createdAt;

  factory AppUser.fromMap(String id, Map<String, dynamic> m) => AppUser(
    id: id,
    email: m['email'] as String? ?? '',
    displayName: m['displayName'] as String? ?? '',
    roleId: m['roleId'] as String? ?? '',
    isActive: m['isActive'] as bool? ?? false,
    createdAt: parseDate(m['createdAt']),
  );
}

class AppRole {
  const AppRole({
    required this.id,
    required this.name,
    required this.permissions,
  });

  final String id;
  final String name;
  final Set<String> permissions;

  factory AppRole.fromMap(String id, Map<String, dynamic> m) => AppRole(
    id: id,
    name: m['name'] as String? ?? id,
    permissions: {...(m['permissions'] as List? ?? const []).cast<String>()},
  );
}

class CounselorProfile {
  const CounselorProfile({
    required this.id,
    required this.title,
    required this.specialty,
    required this.bio,
  });

  final String id;
  final String title;
  final String specialty;
  final String bio;

  factory CounselorProfile.fromMap(String id, Map<String, dynamic> m) =>
      CounselorProfile(
        id: id,
        title: m['title'] as String? ?? '',
        specialty: m['specialty'] as String? ?? '',
        bio: m['bio'] as String? ?? '',
      );
}

/// Belge kimliği danışanın kimliğidir: her danışanın tek danışmanı olur.
class ClientAssignment {
  const ClientAssignment({
    required this.clientId,
    required this.clientName,
    required this.counselorId,
    required this.counselorName,
    required this.isActive,
  });

  final String clientId;
  final String clientName;
  final String counselorId;
  final String counselorName;
  final bool isActive;

  factory ClientAssignment.fromMap(String id, Map<String, dynamic> m) =>
      ClientAssignment(
        clientId: id,
        clientName: m['clientName'] as String? ?? '',
        counselorId: m['counselorId'] as String? ?? '',
        counselorName: m['counselorName'] as String? ?? '',
        isActive: m['isActive'] as bool? ?? false,
      );
}

class AuditLog {
  const AuditLog({
    required this.action,
    required this.targetId,
    required this.createdAt,
  });

  final String action;
  final String targetId;
  final DateTime createdAt;

  factory AuditLog.fromMap(Map<String, dynamic> m) => AuditLog(
    action: m['action'] as String? ?? '',
    targetId: m['targetId'] as String? ?? '',
    createdAt: parseDate(m['createdAt']),
  );
}
