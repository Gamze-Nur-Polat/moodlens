import 'parse.dart';

class EmotionType {
  const EmotionType({
    required this.id,
    required this.label,
    required this.emoji,
    required this.color,
    required this.order,
  });

  final String id;
  final String label;
  final String emoji;
  final int color;
  final int order;

  factory EmotionType.fromMap(String id, Map<String, dynamic> m) => EmotionType(
    id: id,
    label: m['label'] as String? ?? id,
    emoji: m['emoji'] as String? ?? '',
    color: m['color'] as int? ?? 0xFF607D8B,
    order: m['order'] as int? ?? 0,
  );

  Map<String, dynamic> toMap() => {
    'label': label,
    'emoji': emoji,
    'color': color,
    'order': order,
  };

  /// Sıra, modelin çıkış sırasıyla (assets/models/labels.txt) aynıdır.
  static const defaults = <EmotionType>[
    EmotionType(
      id: 'angry',
      label: 'Öfke',
      emoji: '😠',
      color: 0xFFD9534F,
      order: 0,
    ),
    EmotionType(
      id: 'disgust',
      label: 'Tiksinme',
      emoji: '🤢',
      color: 0xFF8A9A3B,
      order: 1,
    ),
    EmotionType(
      id: 'fear',
      label: 'Korku',
      emoji: '😨',
      color: 0xFF7E57C2,
      order: 2,
    ),
    EmotionType(
      id: 'happy',
      label: 'Mutluluk',
      emoji: '😊',
      color: 0xFFE0A100,
      order: 3,
    ),
    EmotionType(
      id: 'neutral',
      label: 'Nötr',
      emoji: '😐',
      color: 0xFF78909C,
      order: 4,
    ),
    EmotionType(
      id: 'sad',
      label: 'Üzüntü',
      emoji: '😢',
      color: 0xFF4285C9,
      order: 5,
    ),
    EmotionType(
      id: 'surprise',
      label: 'Şaşkınlık',
      emoji: '😲',
      color: 0xFFE67E3C,
      order: 6,
    ),
  ];
}

/// Modelin tek bir yüz için ürettiği tahmin. Sunucuya görüntü gitmez.
class EmotionPrediction {
  EmotionPrediction(this.scores)
    : assert(scores.isNotEmpty),
      top = scores.entries.reduce((a, b) => b.value > a.value ? b : a);

  final Map<String, double> scores;
  final MapEntry<String, double> top;

  static const confidenceThreshold = 0.5;
  bool get isConfident => top.value >= confidenceThreshold;
}

class MoodEntry {
  const MoodEntry({
    required this.id,
    required this.userId,
    required this.emotionId,
    required this.intensity,
    required this.source,
    required this.createdAt,
    this.sharedWith,
  });

  final String id;
  final String userId;
  final String emotionId;
  final int intensity;
  final String source;
  final DateTime createdAt;
  final String? sharedWith;

  factory MoodEntry.fromMap(String id, Map<String, dynamic> m) => MoodEntry(
    id: id,
    userId: m['userId'] as String? ?? '',
    emotionId: m['emotionId'] as String? ?? 'neutral',
    intensity: m['intensity'] as int? ?? 3,
    source: m['source'] as String? ?? 'manual',
    createdAt: parseDate(m['createdAt']),
    sharedWith: m['sharedWith'] as String?,
  );
}

class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.userId,
    required this.moodEntryId,
    required this.emotionId,
    required this.intensity,
    required this.title,
    required this.content,
    required this.createdAt,
    this.sharedWith,
  });

  final String id;
  final String userId;
  final String moodEntryId;
  final String emotionId;
  final int intensity;
  final String title;
  final String content;
  final DateTime createdAt;
  final String? sharedWith;

  bool get isShared => sharedWith != null;

  factory JournalEntry.fromMap(String id, Map<String, dynamic> m) =>
      JournalEntry(
        id: id,
        userId: m['userId'] as String? ?? '',
        moodEntryId: m['moodEntryId'] as String? ?? '',
        emotionId: m['emotionId'] as String? ?? 'neutral',
        intensity: m['intensity'] as int? ?? 3,
        title: m['title'] as String? ?? '',
        content: m['content'] as String? ?? '',
        createdAt: parseDate(m['createdAt']),
        sharedWith: m['sharedWith'] as String?,
      );
}

class DailyStat {
  const DailyStat({
    required this.day,
    required this.total,
    required this.counts,
  });

  final String day;
  final int total;
  final Map<String, int> counts;

  factory DailyStat.fromMap(String id, Map<String, dynamic> m) => DailyStat(
    day: id,
    total: m['total'] as int? ?? 0,
    counts: {
      for (final e in (m['counts'] as Map? ?? const {}).entries)
        e.key as String: e.value as int,
    },
  );
}

/// Duygu kimliği -> kayıt sayısı.
Map<String, int> countEmotions(Iterable<MoodEntry> moods) {
  final counts = <String, int>{};
  for (final m in moods) {
    counts[m.emotionId] = (counts[m.emotionId] ?? 0) + 1;
  }
  return counts;
}

Map<String, int> mergeDailyCounts(Iterable<DailyStat> stats) {
  final counts = <String, int>{};
  for (final s in stats) {
    s.counts.forEach((k, v) => counts[k] = (counts[k] ?? 0) + v);
  }
  return counts;
}
