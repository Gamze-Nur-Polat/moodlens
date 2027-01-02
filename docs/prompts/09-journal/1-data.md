# Prompt 09.1: Veri erişimi

- **Gereksinim:** FR-06, FR-07
- **Girdi:** 00-common-rules; 02-database-implementation/2, 03-security-rules/3

## Görev

Günlük kaydının ekleme, okuma, güncelleme ve silme işlemlerini yaz.

## Veri modeli

- `mood_entries`: emotionId, intensity, source, analysisId, sharedWith
- `journal_entries`: moodEntryId, emotionId, intensity, title, content, sharedWith

## Backend iletişimi

- Analiz (varsa), duygu kaydı ve günlük tek batch ile yazılır.
- Silme ve güncelleme iki belgeyi birlikte değiştirir.
- Liste `userId` ile sorgulanır, sıralama istemcide yapılır; bileşik indeks gerekmez.

## Yetkilendirme

- Yazma `moods.write` ister.

## Çıktı

- `lib/repositories/mood_repository.dart`
- `lib/providers/providers.dart` (günlük)

## Kontrol

- Günlük silinince bağlı duygu kaydı da silinir.
