import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/errors.dart';
import '../core/permissions.dart';
import '../models/user_models.dart';

const consentVersion = '1.0';

class AuthRepository {
  AuthRepository(this._auth, this._db);

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  Stream<User?> authState() => _auth.authStateChanges();

  Future<void> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email.trim(), password: password);

  Future<void> signOut() => _auth.signOut();

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await credential.user!.updateDisplayName(name.trim());
    await createProfile(name.trim());
  }

  /// Kullanıcı belgesini ve veri kullanım onayını birlikte oluşturur.
  Future<void> createProfile(String name) async {
    final user = _auth.currentUser;
    if (user == null) throw const AppException('Önce giriş yapmalısınız.');
    final batch = _db.batch()
      ..set(_db.collection('users').doc(user.uid), {
        'email': user.email,
        'displayName': name,
        'roleId': RoleIds.client,
        'isActive': true,
        'createdAt': FieldValue.serverTimestamp(),
      })
      ..set(_db.collection('consents').doc(user.uid), {
        'accepted': true,
        'version': consentVersion,
        'acceptedAt': FieldValue.serverTimestamp(),
      });
    await batch.commit();
  }

  Stream<AppUser?> watchUser(String uid) => _db
      .collection('users')
      .doc(uid)
      .snapshots()
      .map((d) => d.exists ? AppUser.fromMap(d.id, d.data()!) : null);

  Stream<AppRole?> watchRole(String roleId) => _db
      .collection('roles')
      .doc(roleId)
      .snapshots()
      .map((d) => d.exists ? AppRole.fromMap(d.id, d.data()!) : null);

  Future<void> updateName(String uid, String name) =>
      _db.collection('users').doc(uid).update({'displayName': name.trim()});
}
