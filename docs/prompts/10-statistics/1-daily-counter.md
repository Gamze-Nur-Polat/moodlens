# Prompt 10.1: Anonim günlük sayaç

- **Gereksinim:** FR-19
- **Girdi:** 00-common-rules; 09-journal/1

## Görev

Her yeni kayıtta kimlik içermeyen günlük sayacı artır.

## Veri modeli

- `daily_stats/{2026-12-30}`: total, counts{duygu: sayı}

## Backend iletişimi

- `FieldValue.increment` ve `merge` kullanılır; aynı anda gelen kayıtlar birbirini ezmez.
- Kayıttan sonra ayrı yazılır.

## Hata yönetimi ve doğrulama

- Sayaç yazılamazsa kullanıcının kaydı etkilenmez.

## Çıktı

- `lib/repositories/mood_repository.dart` (_incrementDailyStat, watchDailyStats)

## Kontrol

- Yeni kayıttan sonra o günün toplamı 1 artar.
