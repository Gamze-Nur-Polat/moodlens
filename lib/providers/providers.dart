import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/care_models.dart';
import '../models/mood_models.dart';
import '../models/user_models.dart';
import '../repositories/admin_repository.dart';
import '../repositories/auth_repository.dart';
import '../repositories/care_repository.dart';
import '../repositories/mood_repository.dart';
import '../services/emotion_service.dart';

final _db = Provider((ref) => FirebaseFirestore.instance);

final authRepositoryProvider = Provider(
  (ref) => AuthRepository(FirebaseAuth.instance, ref.watch(_db)),
);
final adminRepositoryProvider = Provider(
  (ref) => AdminRepository(ref.watch(_db)),
);
final moodRepositoryProvider = Provider(
  (ref) => MoodRepository(ref.watch(_db)),
);
final careRepositoryProvider = Provider(
  (ref) => CareRepository(ref.watch(_db)),
);
final emotionServiceProvider = Provider((ref) {
  final service = EmotionService();
  ref.onDispose(service.dispose);
  return service;
});

// ----- Oturum ve yetki -----
final authStateProvider = StreamProvider<User?>(
  (ref) => ref.watch(authRepositoryProvider).authState(),
);

final uidProvider = Provider<String?>(
  (ref) => ref.watch(authStateProvider).value?.uid,
);

final currentUserProvider = StreamProvider<AppUser?>((ref) {
  final uid = ref.watch(uidProvider);
  if (uid == null) return Stream.value(null);
  return ref.watch(authRepositoryProvider).watchUser(uid);
});

final currentRoleProvider = StreamProvider<AppRole?>((ref) {
  final roleId = ref.watch(
    currentUserProvider.select((u) => u.value?.roleId ?? ''),
  );
  if (roleId.isEmpty) return Stream.value(null);
  return ref.watch(authRepositoryProvider).watchRole(roleId);
});

final permissionsProvider = Provider<Set<String>>(
  (ref) => ref.watch(currentRoleProvider).value?.permissions ?? const {},
);

/// Oturum açıkken `stream` sonucunu, kapalıyken boş liste verir.
Stream<List<T>> _forUser<T>(
  Ref ref,
  Stream<List<T>> Function(String uid) stream,
) {
  final uid = ref.watch(uidProvider);
  return uid == null ? Stream.value(<T>[]) : stream(uid);
}

// ----- Duygu ve günlük -----
final _remoteEmotionTypes = StreamProvider<List<EmotionType>>((ref) {
  if (ref.watch(uidProvider) == null) return Stream.value(const []);
  return ref.watch(moodRepositoryProvider).watchEmotionTypes();
});

/// Koleksiyon boşsa veya okunamazsa varsayılan duygu listesi kullanılır.
final emotionTypesProvider = Provider<List<EmotionType>>((ref) {
  final remote = ref.watch(_remoteEmotionTypes).value ?? const [];
  return remote.isEmpty ? EmotionType.defaults : remote;
});

final emotionByIdProvider = Provider.family<EmotionType, String>((ref, id) {
  final types = ref.watch(emotionTypesProvider);
  return types.firstWhere(
    (e) => e.id == id,
    orElse: () => EmotionType.defaults[4],
  );
});

final moodsProvider = StreamProvider.autoDispose<List<MoodEntry>>(
  (ref) => _forUser(ref, ref.watch(moodRepositoryProvider).watchMoods),
);
final journalsProvider = StreamProvider.autoDispose<List<JournalEntry>>(
  (ref) => _forUser(ref, ref.watch(moodRepositoryProvider).watchJournals),
);
final sharedMoodsProvider = StreamProvider.autoDispose
    .family<List<MoodEntry>, String>(
      (ref, clientId) => _forUser(
        ref,
        (uid) =>
            ref.watch(moodRepositoryProvider).watchSharedMoods(uid, clientId),
      ),
    );
final sharedJournalsProvider = StreamProvider.autoDispose
    .family<List<JournalEntry>, String>(
      (ref, clientId) => _forUser(
        ref,
        (uid) => ref
            .watch(moodRepositoryProvider)
            .watchSharedJournals(uid, clientId),
      ),
    );
final dailyStatsProvider = StreamProvider.autoDispose<List<DailyStat>>(
  (ref) => ref.watch(moodRepositoryProvider).watchDailyStats(),
);

// ----- Danışman takibi -----
final myAssignmentProvider = StreamProvider<ClientAssignment?>((ref) {
  final uid = ref.watch(uidProvider);
  if (uid == null) return Stream.value(null);
  return ref.watch(careRepositoryProvider).watchMyAssignment(uid);
});
final clientsProvider = StreamProvider.autoDispose<List<ClientAssignment>>(
  (ref) => _forUser(ref, ref.watch(careRepositoryProvider).watchClients),
);
final counselorProfileProvider = StreamProvider.autoDispose
    .family<CounselorProfile?, String>(
      (ref, id) => ref.watch(careRepositoryProvider).watchCounselorProfile(id),
    );
final tasksProvider = StreamProvider.autoDispose.family<List<CareTask>, bool>(
  (ref, asCounselor) => _forUser(
    ref,
    (uid) => ref
        .watch(careRepositoryProvider)
        .watchTasks(uid, asCounselor: asCounselor),
  ),
);
final appointmentsProvider = StreamProvider.autoDispose
    .family<List<Appointment>, bool>(
      (ref, asCounselor) => _forUser(
        ref,
        (uid) => ref
            .watch(careRepositoryProvider)
            .watchAppointments(uid, asCounselor: asCounselor),
      ),
    );
final sessionNotesProvider = StreamProvider.autoDispose
    .family<List<SessionNote>, String>(
      (ref, clientId) => _forUser(
        ref,
        (uid) =>
            ref.watch(careRepositoryProvider).watchSessionNotes(uid, clientId),
      ),
    );
final exercisesProvider = StreamProvider.autoDispose<List<Exercise>>(
  (ref) => ref.watch(careRepositoryProvider).watchExercises(),
);
final notificationsProvider = StreamProvider.autoDispose<List<AppNotification>>(
  (ref) => _forUser(ref, ref.watch(careRepositoryProvider).watchNotifications),
);

// ----- Yönetim -----
final usersProvider = StreamProvider.autoDispose<List<AppUser>>(
  (ref) => ref.watch(adminRepositoryProvider).watchUsers(),
);
final rolesProvider = StreamProvider.autoDispose<List<AppRole>>(
  (ref) => ref.watch(adminRepositoryProvider).watchRoles(),
);
final assignmentsProvider = StreamProvider.autoDispose<List<ClientAssignment>>(
  (ref) => ref.watch(adminRepositoryProvider).watchAssignments(),
);
final auditLogsProvider = StreamProvider.autoDispose<List<AuditLog>>(
  (ref) => ref.watch(adminRepositoryProvider).watchAuditLogs(),
);
