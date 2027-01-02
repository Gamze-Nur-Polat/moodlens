# Prompt 03.1: Ortak fonksiyonlar

- **Gereksinim:** NFR-02, FR-03
- **Girdi:** 00-common-rules; docs/06

## Görev

Kuralların tekrar etmemesi için ortak denetim fonksiyonlarını yaz.

## Yetkilendirme

- `active()`: oturum açık ve hesap kapatılmamış.
- `can(yetki)`: yetkiyi `users.roleId → roles.permissions` yolundan okur.
- `isCounselorOf()` ve `isMyCounselor()`: etkin danışman atamasını denetler.

## Hata yönetimi ve doğrulama

- `changedOnly`, `unchanged`, `text` ve `validEmotion` alan ve değer denetimi yapar.

## Çıktı

- `firestore.rules` (ortak fonksiyonlar)

## Kontrol

- Yetki denetimi `can()` ile yapılır; admin için `isAdmin()` kullanılır.
