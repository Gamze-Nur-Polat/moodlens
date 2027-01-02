# Prompt 06.1: Yetki anahtarları

- **Gereksinim:** FR-16
- **Girdi:** 00-common-rules; docs/06

## Görev

13 yetki anahtarını ve rol kimliklerini tek dosyada tanımla.

## Veri modeli

- `roles`: name, permissions[]
- Anahtar biçimi `alan.işlem`, örnek: `moods.write`, `tasks.manage`.

## İş kuralları

- Anahtarlar `Perm`, rol kimlikleri `RoleIds` sınıfındadır; başka yerde metin olarak yazılmaz.
- Her anahtarın Türkçe açıklaması vardır.

## Backend iletişimi

- `permissionsProvider` oturumdaki rolün yetkilerini canlı izler.

## Çıktı

- `lib/core/permissions.dart`
- `lib/providers/providers.dart` (yetki)

## Kontrol

- Anahtarlar `firestore.rules` içindekilerle birebir aynıdır.
