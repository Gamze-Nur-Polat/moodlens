# Prompt 06.2: Roller ekranı

- **Gereksinim:** FR-16, FR-17
- **Girdi:** 00-common-rules; 1. adımın çıktısı, 05-user-management/1

## Görev

Rollerin yetkilerini gösteren ve değiştiren ekranı yaz.

## Ekran ve davranış

- Her rol açılır satırdır; 13 yetki Türkçe adıyla onay kutusu olarak görünür.

## İş kuralları

- Admin rolü kilitlidir; yönetici kendini dışarıda bırakamaz.

## Backend iletişimi

- Yetki listesi ve denetim kaydı birlikte yazılır, açık oturumlara canlı yansır.

## Yetkilendirme

- Ekranı `roles.manage` açar; yazmayı sunucuda yalnızca `admin` rolü yapabilir.

## Hata yönetimi ve doğrulama

- Yazma reddedilirse kutu eski durumunda kalır.

## Çıktı

- `lib/screens/admin/roles_screen.dart`
- `lib/repositories/admin_repository.dart` (setPermissions)

## Kontrol

- Yetki kapatılıp açılınca ilgili kullanıcının menüsü değişir.
