String _two(int n) => n.toString().padLeft(2, '0');

const _months = [
  'Oca',
  'Şub',
  'Mar',
  'Nis',
  'May',
  'Haz',
  'Tem',
  'Ağu',
  'Eyl',
  'Eki',
  'Kas',
  'Ara',
];

String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

String formatDateTime(DateTime d) =>
    '${formatDate(d)} ${_two(d.hour)}:${_two(d.minute)}';

/// `daily_stats` belge kimliği: 2026-12-30
String dayKey(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

/// Türkçe büyük İ/I harflerini doğru küçülterek arama yapmayı sağlar.
String normalizeForSearch(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
