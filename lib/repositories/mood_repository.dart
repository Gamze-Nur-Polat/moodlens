import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/formatters.dart';
import '../models/mood_models.dart';

class MoodRepository {
  MoodRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _moods =>
      _db.collection('mood_entries');
  CollectionReference<Map<String, dynamic>> get _journals =>
      _db.collection('journal_entries');

  Stream<List<EmotionType>> watchEmotionTypes() => _db
      .collection('emotion_types')
      .snapshots()
      .map(
        (s) =>
            [for (final d in s.docs) EmotionType.fromMap(d.id, d.data())]
              ..sort((a, b) => a.order.compareTo(b.order)),
      );

  // Bileşik indeks gerektirmemek için sıralama istemcide yapılır.
  List<MoodEntry> _toMoods(QuerySnapshot<Map<String, dynamic>> s) =>
      [for (final d in s.docs) MoodEntry.fromMap(d.id, d.data())]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  List<JournalEntry> _toJournals(QuerySnapshot<Map<String, dynamic>> s) =>
      [for (final d in s.docs) JournalEntry.fromMap(d.id, d.data())]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  Stream<List<MoodEntry>> watchMoods(String uid) =>
      _moods.where('userId', isEqualTo: uid).snapshots().map(_toMoods);

  Stream<List<JournalEntry>> watchJournals(String uid) =>
      _journals.where('userId', isEqualTo: uid).snapshots().map(_toJournals);

  Stream<List<MoodEntry>> watchSharedMoods(
    String counselorId,
    String clientId,
  ) => _moods
      .where('sharedWith', isEqualTo: counselorId)
      .where('userId', isEqualTo: clientId)
      .snapshots()
      .map(_toMoods);

  Stream<List<JournalEntry>> watchSharedJournals(
    String counselorId,
    String clientId,
  ) => _journals
      .where('sharedWith', isEqualTo: counselorId)
      .where('userId', isEqualTo: clientId)
      .snapshots()
      .map(_toJournals);

  /// Analiz (varsa), duygu kaydı ve günlük tek işlemde yazılır.
  Future<void> createEntry({
    required String uid,
    required String emotionId,
    required int intensity,
    required String title,
    required String content,
    String? shareWith,
    EmotionPrediction? prediction,
  }) async {
    final batch = _db.batch();
    final moodRef = _moods.doc();
    String? analysisId;
    if (prediction != null) {
      final ref = _db.collection('emotion_analyses').doc();
      analysisId = ref.id;
      batch.set(ref, {
        'userId': uid,
        'predictedEmotion': prediction.top.key,
        'finalEmotion': emotionId,
        'confidence': prediction.top.value.clamp(0.0, 1.0),
        'scores': prediction.scores,
        'modelVersion': 'fer2013-cnn-v1',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
    batch
      ..set(moodRef, {
        'userId': uid,
        'emotionId': emotionId,
        'intensity': intensity,
        'source': prediction == null ? 'manual' : 'camera',
        'analysisId': analysisId,
        'sharedWith': shareWith,
        'createdAt': FieldValue.serverTimestamp(),
      })
      ..set(_journals.doc(), {
        'userId': uid,
        'moodEntryId': moodRef.id,
        'emotionId': emotionId,
        'intensity': intensity,
        'title': title.trim(),
        'content': content.trim(),
        'sharedWith': shareWith,
        'createdAt': FieldValue.serverTimestamp(),
      });
    await batch.commit();
    await _incrementDailyStat(emotionId);
  }

  /// Anonim sayaç. Hata verirse kullanıcının kaydı etkilenmez.
  Future<void> _incrementDailyStat(String emotionId) async {
    try {
      await _db.collection('daily_stats').doc(dayKey(DateTime.now())).set({
        'total': FieldValue.increment(1),
        'counts': {emotionId: FieldValue.increment(1)},
      }, SetOptions(merge: true));
    } on FirebaseException {
      return;
    }
  }

  Future<void> updateEntry(
    JournalEntry entry, {
    required String emotionId,
    required int intensity,
    required String title,
    required String content,
    String? shareWith,
  }) {
    final batch = _db.batch()
      ..update(_journals.doc(entry.id), {
        'emotionId': emotionId,
        'intensity': intensity,
        'title': title.trim(),
        'content': content.trim(),
        'sharedWith': shareWith,
      })
      ..update(_moods.doc(entry.moodEntryId), {
        'emotionId': emotionId,
        'intensity': intensity,
        'sharedWith': shareWith,
      });
    return batch.commit();
  }

  Future<void> deleteEntry(JournalEntry entry) {
    final batch = _db.batch()
      ..delete(_journals.doc(entry.id))
      ..delete(_moods.doc(entry.moodEntryId));
    return batch.commit();
  }

  /// Danışman değişince eski danışmanla yapılan paylaşımları kaldırır.
  Future<void> revokeStaleShares(String uid, String? counselorId) async {
    for (final collection in [_moods, _journals]) {
      final docs = await collection.where('userId', isEqualTo: uid).get();
      final stale = docs.docs.where((d) {
        final sharedWith = d.data()['sharedWith'];
        return sharedWith != null && sharedWith != counselorId;
      });
      for (final d in stale) {
        await d.reference.update({'sharedWith': null});
      }
    }
  }

  /// Son 30 günün sayaçları, eskiden yeniye.
  Stream<List<DailyStat>> watchDailyStats() {
    final first = dayKey(DateTime.now().subtract(const Duration(days: 29)));
    return _db
        .collection('daily_stats')
        .where(FieldPath.documentId, isGreaterThanOrEqualTo: first)
        .snapshots()
        .map(
          (s) => [for (final d in s.docs) DailyStat.fromMap(d.id, d.data())],
        );
  }
}
