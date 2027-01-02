# Prompt 13.1: Randevu verisi ve durumlar

- **Gereksinim:** FR-12, FR-14
- **Girdi:** 00-common-rules; 02-database-implementation/3, 03-security-rules/4

## Görev

Randevu oluşturma ve durum değiştirme işlemlerini yaz.

## Veri modeli

- `appointments`: startsAt, status, note, clientId, clientName, counselorId, counselorName

## İş kuralları

- requested → planned → done; açık randevu cancelled olabilir.
- Danışan yalnızca iptal edebilir.

## Backend iletişimi

- Oluşturma ve durum değişikliği karşı tarafa bildirim üretir.

## Yetkilendirme

- `appointments.request`, `appointments.manage`

## Çıktı

- `lib/repositories/care_repository.dart` (randevular)

## Kontrol

- Danışanın isteği danışmana "Randevu isteği" bildirimi gönderir.
