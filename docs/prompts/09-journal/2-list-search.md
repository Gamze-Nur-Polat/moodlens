# Prompt 09.2: Liste, arama ve ayrıntı

- **Gereksinim:** FR-07
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Günlük listesini, aramayı, duygu filtresini ve ayrıntı ekranını yaz.

## Ekran ve davranış

- Arama kutusu, duygu çipleri, paylaşım simgesi.
- Ayrıntı: duygu, yoğunluk, tarih, not, paylaşım durumu, düzenle ve sil.

## İş kuralları

- Arama başlık ve notta yapılır, `normalizeForSearch` kullanır.

## Hata yönetimi ve doğrulama

- Hiç kayıt yok ile aramaya uyan kayıt yok durumlarının metni farklıdır.
- Silmeden önce onay istenir.

## Çıktı

- `lib/screens/journal/journal_list_screen.dart`
- `lib/screens/journal/journal_detail_screen.dart`

## Kontrol

- "IŞIK" araması "ışık" içeren kaydı bulur.
