# Prompt 11.1: Takip verisi

- **Gereksinim:** FR-10, FR-13
- **Girdi:** 00-common-rules; 02-database-implementation/1, 03-security-rules/4

## Görev

Atama, paylaşılan kayıt ve seans notu sorgularını yaz.

## Veri modeli

- `client_assignments`, `session_notes`, `counselor_profiles`

## Backend iletişimi

- Danışanlar `counselorId` ile sorgulanır.
- Paylaşılan kayıtlar `sharedWith` ve `userId` eşitliğiyle sorgulanır; kural dışı belge istenmez.

## Yetkilendirme

- `clients.read`, `session_notes.manage`

## Çıktı

- `lib/repositories/care_repository.dart`
- `lib/repositories/mood_repository.dart` (watchShared…)

## Kontrol

- Paylaşılmamış kayıt sorgu sonucunda yer almaz.
