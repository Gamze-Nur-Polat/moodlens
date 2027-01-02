# Prompt 09.3: Ekleme ve düzenleme formu

- **Gereksinim:** FR-06, FR-07
- **Girdi:** 00-common-rules; 1. adımın çıktısı, 08-emotion-analysis/4

## Görev

Yeni kayıt ve düzenleme için ortak formu yaz.

## Ekran ve davranış

- Duygu seçimi, 1-5 yoğunluk kaydırıcısı, başlık, not, paylaşım anahtarı.
- Analizden gelindiyse duygu seçili açılır.
- Kaydederken düğme kapanır ve "Kaydediliyor…" yazar.

## Hata yönetimi ve doğrulama

- Duygu zorunludur. Başlık en çok 120, not en çok 5000 karakterdir.

## Çıktı

- `lib/screens/journal/journal_edit_screen.dart`

## Kontrol

- Ekle, düzenle, ara, sil akışı her adımda listeyi günceller (T-05).
