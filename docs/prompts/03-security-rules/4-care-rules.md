# Prompt 03.4: Takip kuralları

- **Gereksinim:** FR-10 - FR-14, FR-18
- **Girdi:** 00-common-rules; 1. adımın çıktısı, docs/modules/counselor-tracking.md

## Görev

`tasks`, `appointments`, `session_notes`, `exercises` ve `notifications` kurallarını yaz.

## İş kuralları

- Danışman yalnızca kendi danışanına görev, randevu ve not ekler.
- Danışan görevde yalnızca `isDone` ve `doneAt`, randevuda yalnızca iptal durumunu değiştirir.

## Yetkilendirme

- Seans notunu yalnızca yazan danışman okur.
- Bildirimi danışan ile kendi danışmanı birbirine yazar; kural ayrıca admine izin verir.

## Çıktı

- `firestore.rules` (danışman takibi)

## Kontrol

- Danışan görevin başlığını değiştiremez.
