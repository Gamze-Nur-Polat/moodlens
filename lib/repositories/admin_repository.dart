import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/permissions.dart';
import '../models/mood_models.dart';
import '../models/user_models.dart';

class AdminRepository {
  AdminRepository(this._db);

  final FirebaseFirestore _db;

  Stream<List<AppUser>> watchUsers() => _db
      .collection('users')
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) AppUser.fromMap(d.id, d.data())]
              ..sort((a, b) => a.displayName.compareTo(b.displayName)),
      );

  Stream<List<AppRole>> watchRoles() => _db
      .collection('roles')
      .snapshots()
      .map((s) => [for (final d in s.docs) AppRole.fromMap(d.id, d.data())]);

  Stream<List<ClientAssignment>> watchAssignments() => _db
      .collection('client_assignments')
      .snapshots()
      .map(
        (s) => [
          for (final d in s.docs) ClientAssignment.fromMap(d.id, d.data()),
        ],
      );

  Stream<List<AuditLog>> watchAuditLogs() => _db
      .collection('audit_logs')
      .orderBy('createdAt', descending: true)
      .limit(100)
      .snapshots()
      .map((s) => [for (final d in s.docs) AuditLog.fromMap(d.data())]);

  void _audit(WriteBatch batch, String actorId, String action, String target) =>
      batch.set(_db.collection('audit_logs').doc(), {
        'actorId': actorId,
        'action': action,
        'targetId': target,
        'createdAt': FieldValue.serverTimestamp(),
      });

  Future<void> setRole(String actorId, AppUser user, String roleId) {
    final batch = _db.batch()
      ..update(_db.collection('users').doc(user.id), {'roleId': roleId});
    _audit(batch, actorId, 'Rol değişti: ${user.roleId} → $roleId', user.id);
    return batch.commit();
  }

  Future<void> setActive(String actorId, AppUser user, bool active) {
    final batch = _db.batch()
      ..update(_db.collection('users').doc(user.id), {'isActive': active});
    _audit(
      batch,
      actorId,
      active ? 'Hesap açıldı' : 'Hesap kapatıldı',
      user.id,
    );
    return batch.commit();
  }

  /// [counselor] null ise mevcut atama kaldırılır.
  Future<void> assignCounselor(
    String actorId,
    AppUser client,
    AppUser? counselor,
  ) {
    final ref = _db.collection('client_assignments').doc(client.id);
    final batch = _db.batch();
    if (counselor == null) {
      batch.delete(ref);
    } else {
      batch.set(ref, {
        'clientName': client.displayName,
        'counselorId': counselor.id,
        'counselorName': counselor.displayName,
        'isActive': true,
        'assignedAt': FieldValue.serverTimestamp(),
      });
    }
    _audit(
      batch,
      actorId,
      counselor == null ? 'Danışman ataması kaldırıldı' : 'Danışman atandı',
      client.id,
    );
    return batch.commit();
  }

  Future<void> setPermissions(
    String actorId,
    AppRole role,
    Set<String> permissions,
  ) {
    final batch = _db.batch()
      ..update(_db.collection('roles').doc(role.id), {
        'permissions': permissions.toList(),
      });
    _audit(batch, actorId, 'Rol yetkileri güncellendi', role.id);
    return batch.commit();
  }

  /// İlk kurulumda admin tarafından bir kez çalıştırılır.
  Future<void> seedInitialData() {
    final batch = _db.batch();
    defaultRoles.forEach((id, role) {
      batch.set(_db.collection('roles').doc(id), {
        'name': role.$1,
        'permissions': role.$2,
      });
    });
    for (final e in EmotionType.defaults) {
      batch.set(_db.collection('emotion_types').doc(e.id), e.toMap());
    }
    for (final (id, title, description, minutes) in _exercises) {
      batch.set(_db.collection('exercises').doc(id), {
        'title': title,
        'description': description,
        'minutes': minutes,
      });
    }
    return batch.commit();
  }

  static const defaultRoles = <String, (String, List<String>)>{
    RoleIds.client: (
      'Danışan',
      [Perm.moodsWrite, Perm.tasksComplete, Perm.appointmentsRequest],
    ),
    RoleIds.counselor: (
      'Danışman',
      [
        Perm.clientsRead,
        Perm.tasksManage,
        Perm.appointmentsManage,
        Perm.sessionNotesManage,
      ],
    ),
    RoleIds.admin: (
      'Admin',
      [
        Perm.usersManage,
        Perm.rolesManage,
        Perm.assignmentsManage,
        Perm.exercisesManage,
        Perm.auditRead,
        Perm.globalStatsRead,
      ],
    ),
    RoleIds.observer: ('Gözlemci', [Perm.globalStatsRead]),
  };

  static const _exercises = [
    (
      'nefes',
      'Yavaş nefes',
      'Rahat bir şekilde otur. Burnundan yavaşça nefes al, ağzından daha uzun sürede ver. Rahatsız hissedersen normal nefesine dön.',
      5,
    ),
    (
      'bes_duyu',
      'Beş duyu',
      'Çevrende gördüğün 5, dokunabildiğin 4, duyduğun 3, kokladığın 2 ve tattığın 1 şeyi fark et.',
      5,
    ),
    (
      'uc_iyi_sey',
      'Üç iyi şey',
      'Bugün iyi giden üç şeyi ve neden iyi geldiklerini günlüğüne yaz.',
      10,
    ),
    (
      'kisa_yuruyus',
      'Kısa yürüyüş',
      'Telefonuna bakmadan kısa bir yürüyüş yap ve çevrendeki sesleri dinle.',
      15,
    ),
  ];
}
