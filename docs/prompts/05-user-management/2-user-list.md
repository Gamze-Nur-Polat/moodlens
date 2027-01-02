# Prompt 05.2: Kullanıcı listesi

- **Gereksinim:** FR-15
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Kullanıcıları arama ve role göre filtreleme ekranını yaz.

## Ekran ve davranış

- Ad veya e-posta araması, role göre filtre çipleri.
- Satıra dokununca Kullanıcı ayrıntısı açılır.

## Yetkilendirme

- Sekme yalnızca `users.manage` yetkisiyle görünür.

## Hata yönetimi ve doğrulama

- Sonuç yoksa boş durum gösterilir.

## Çıktı

- `lib/screens/admin/users_screen.dart`

## Kontrol

- Arama Türkçe İ/I harflerini doğru eşleştirir.
