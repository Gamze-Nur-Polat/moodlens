# Prompt 12.4: Egzersiz yönetimi

- **Gereksinim:** FR-18
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Adminin egzersizleri eklediği, düzenlediği ve sildiği ekranları yaz.

## Ekran ve davranış

- Liste: başlık ve süre. Form: başlık, açıklama, süre.

## Yetkilendirme

- Sekme `exercises.manage` ister.

## Hata yönetimi ve doğrulama

- Süre 1 ile 120 dakika arasında tam sayıdır.

## Çıktı

- `lib/screens/admin/exercises_screen.dart`

## Kontrol

- Eklenen egzersiz görev formundaki listede görünür.
