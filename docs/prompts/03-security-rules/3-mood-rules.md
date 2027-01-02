# Prompt 03.3: Duygu ve günlük kuralları

- **Gereksinim:** FR-07, FR-08, FR-19, NFR-02
- **Girdi:** 00-common-rules; 1. adımın çıktısı, docs/modules/journal.md

## Görev

`emotion_types`, `emotion_analyses`, `mood_entries`, `journal_entries` ve `daily_stats` kurallarını yaz.

## İş kuralları

- Danışan yalnızca atanmış danışmanıyla paylaşabilir (`validShare`).
- `userId` ve `createdAt` sonradan değişmez.

## Yetkilendirme

- Kaydı sahibi ve `sharedWith` alanındaki danışman okur; admin okuyamaz.
- `daily_stats` okumak `stats.global.read` ister; her yazma sayacı yalnızca 1 artırır.

## Hata yönetimi ve doğrulama

- Başlık en çok 120, not en çok 5000 karakter, yoğunluk 1-5, duygu kimliği listeden.

## Çıktı

- `firestore.rules` (duygu kayıtları)

## Kontrol

- R-01, R-02, R-04 reddedilir; R-05 izin alır.
