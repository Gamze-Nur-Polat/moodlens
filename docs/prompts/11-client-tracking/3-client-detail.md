# Prompt 11.3: Danışan ayrıntısı ve seans notu

- **Gereksinim:** FR-10, FR-13
- **Girdi:** 00-common-rules; 1. ve 2. adımın çıktısı

## Görev

Paylaşılan verileri ve danışmanın notlarını üç sekmede gösteren ekranı yaz.

## Ekran ve davranış

- Özet: paylaşılan kayıtların dağılımı. Günlükler: salt okunur kayıtlar. Notlarım: seans notları.
- Üstte Görev ver kısayolu.

## İş kuralları

- Yalnızca paylaşılan kayıtların gösterildiği ekranda yazar.
- Seans notunu yalnızca yazan danışman görür.

## Hata yönetimi ve doğrulama

- Boş not kaydedilmez, not en çok 5000 karakterdir, silmeden önce onay istenir.

## Çıktı

- `lib/screens/counselor/client_detail_screen.dart`

## Kontrol

- Danışan paylaşımı kapatınca kayıt listeden kalkar (T-08).
