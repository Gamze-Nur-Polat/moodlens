# Prompt 12.1: Görev ve egzersiz verisi

- **Gereksinim:** FR-11, FR-18
- **Girdi:** 00-common-rules; 02-database-implementation/3, 03-security-rules/4

## Görev

Görev ve egzersiz işlemlerini yaz.

## Veri modeli

- `tasks`: title, description, exerciseId, dueDate, isDone, doneAt, clientId, counselorId
- `exercises`: title, description, minutes

## Backend iletişimi

- Görevler son tarihe göre sıralanır.
- Yeni görev danışana bildirim üretir; düzenleme üretmez.

## Yetkilendirme

- `tasks.manage`, `tasks.complete`, `exercises.manage`

## Çıktı

- `lib/repositories/care_repository.dart` (görevler, egzersizler)

## Kontrol

- Görev eklenince danışanın bildirim sayısı artar.
