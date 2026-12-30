import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/care_models.dart';
import '../models/user_models.dart';

class CareRepository {
  CareRepository(this._db);

  final FirebaseFirestore _db;

  // ----- Atamalar ve danışman profili -----
  Stream<ClientAssignment?> watchMyAssignment(String clientId) => _db
      .collection('client_assignments')
      .doc(clientId)
      .snapshots()
      .map((d) => d.exists ? ClientAssignment.fromMap(d.id, d.data()!) : null);

  Stream<List<ClientAssignment>> watchClients(String counselorId) => _db
      .collection('client_assignments')
      .where('counselorId', isEqualTo: counselorId)
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) ClientAssignment.fromMap(d.id, d.data())]
              ..sort((a, b) => a.clientName.compareTo(b.clientName)),
      );

  Stream<CounselorProfile?> watchCounselorProfile(String id) => _db
      .collection('counselor_profiles')
      .doc(id)
      .snapshots()
      .map((d) => d.exists ? CounselorProfile.fromMap(d.id, d.data()!) : null);

  Future<void> saveCounselorProfile(CounselorProfile p) => _db
      .collection('counselor_profiles')
      .doc(p.id)
      .set({'title': p.title, 'specialty': p.specialty, 'bio': p.bio});

  // ----- Görevler -----
  Stream<List<CareTask>> watchTasks(String uid, {required bool asCounselor}) =>
      _db
          .collection('tasks')
          .where(asCounselor ? 'counselorId' : 'clientId', isEqualTo: uid)
          .snapshots()
          .map(
            (s) =>
                [for (final d in s.docs) CareTask.fromMap(d.id, d.data())]
                  ..sort((a, b) => a.dueDate.compareTo(b.dueDate)),
          );

  Future<void> saveTask({
    CareTask? existing,
    required ClientAssignment client,
    required String title,
    required String description,
    required DateTime dueDate,
    String? exerciseId,
  }) async {
    final fields = {
      'title': title.trim(),
      'description': description.trim(),
      'dueDate': dueDate,
      'exerciseId': exerciseId,
    };
    if (existing != null) {
      await _db.collection('tasks').doc(existing.id).update(fields);
      return;
    }
    await _db.collection('tasks').add({
      ...fields,
      'clientId': client.clientId,
      'clientName': client.clientName,
      'counselorId': client.counselorId,
      'isDone': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await notify(
      from: client.counselorId,
      to: client.clientId,
      title: 'Yeni görev',
      body: title.trim(),
    );
  }

  Future<void> setTaskDone(CareTask task, bool done) =>
      _db.collection('tasks').doc(task.id).update({
        'isDone': done,
        'doneAt': done ? FieldValue.serverTimestamp() : null,
      });

  Future<void> deleteTask(String id) =>
      _db.collection('tasks').doc(id).delete();

  // ----- Randevular -----
  Stream<List<Appointment>> watchAppointments(
    String uid, {
    required bool asCounselor,
  }) => _db
      .collection('appointments')
      .where(asCounselor ? 'counselorId' : 'clientId', isEqualTo: uid)
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) Appointment.fromMap(d.id, d.data())]
              ..sort((a, b) => b.startsAt.compareTo(a.startsAt)),
      );

  Future<void> createAppointment({
    required ClientAssignment client,
    required DateTime startsAt,
    required String note,
    required bool asCounselor,
  }) async {
    await _db.collection('appointments').add({
      'clientId': client.clientId,
      'clientName': client.clientName,
      'counselorId': client.counselorId,
      'counselorName': client.counselorName,
      'startsAt': startsAt,
      'note': note.trim(),
      'status':
          (asCounselor
                  ? AppointmentStatus.planned
                  : AppointmentStatus.requested)
              .name,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await notify(
      from: asCounselor ? client.counselorId : client.clientId,
      to: asCounselor ? client.clientId : client.counselorId,
      title: asCounselor ? 'Yeni randevu' : 'Randevu isteği',
      body: asCounselor
          ? 'Danışmanınız yeni bir randevu oluşturdu.'
          : '${client.clientName} randevu istedi.',
    );
  }

  Future<void> setAppointmentStatus(
    Appointment a,
    AppointmentStatus status, {
    required String actorId,
  }) async {
    await _db.collection('appointments').doc(a.id).update({
      'status': status.name,
    });
    await notify(
      from: actorId,
      to: actorId == a.clientId ? a.counselorId : a.clientId,
      title: 'Randevu güncellendi',
      body: 'Yeni durum: ${status.label}',
    );
  }

  // ----- Seans notları (yalnızca danışman) -----
  Stream<List<SessionNote>> watchSessionNotes(
    String counselorId,
    String clientId,
  ) => _db
      .collection('session_notes')
      .where('counselorId', isEqualTo: counselorId)
      .where('clientId', isEqualTo: clientId)
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) SessionNote.fromMap(d.id, d.data())]
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      );

  Future<void> addSessionNote(ClientAssignment client, String content) =>
      _db.collection('session_notes').add({
        'counselorId': client.counselorId,
        'clientId': client.clientId,
        'content': content.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

  Future<void> deleteSessionNote(String id) =>
      _db.collection('session_notes').doc(id).delete();

  // ----- Egzersizler -----
  Stream<List<Exercise>> watchExercises() => _db
      .collection('exercises')
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) Exercise.fromMap(d.id, d.data())]
              ..sort((a, b) => a.title.compareTo(b.title)),
      );

  Future<void> saveExercise({
    String? id,
    required String title,
    required String description,
    required int minutes,
  }) => _db.collection('exercises').doc(id).set({
    'title': title.trim(),
    'description': description.trim(),
    'minutes': minutes,
  });

  Future<void> deleteExercise(String id) =>
      _db.collection('exercises').doc(id).delete();

  // ----- Bildirimler -----
  Stream<List<AppNotification>> watchNotifications(String uid) => _db
      .collection('notifications')
      .where('userId', isEqualTo: uid)
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) AppNotification.fromMap(d.id, d.data())]
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      );

  /// Bildirim yazılamazsa asıl işlem geri alınmaz.
  Future<void> notify({
    required String from,
    required String to,
    required String title,
    required String body,
  }) async {
    try {
      await _db.collection('notifications').add({
        'userId': to,
        'createdBy': from,
        'title': title,
        'body': body,
        'isRead': false,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException {
      return;
    }
  }

  Future<void> markRead(String id) =>
      _db.collection('notifications').doc(id).update({'isRead': true});

  Future<void> deleteNotification(String id) =>
      _db.collection('notifications').doc(id).delete();
}
