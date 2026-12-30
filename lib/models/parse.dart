/// Firestore Timestamp nesnesini, modelleri Firebase'e bağlamadan çevirir.
DateTime parseDate(dynamic v) {
  if (v is DateTime) return v;
  if (v == null) return DateTime.now(); // Sunucu zamanı henüz yazılmadı.
  return (v as dynamic).toDate() as DateTime;
}

DateTime? parseNullableDate(dynamic v) => v == null ? null : parseDate(v);
