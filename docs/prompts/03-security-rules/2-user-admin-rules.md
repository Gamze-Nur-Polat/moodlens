# Prompt 03.2: Kullanıcı ve yönetim kuralları

- **Gereksinim:** FR-01, FR-15, FR-16, FR-17
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

`users`, `roles`, `client_assignments`, `counselor_profiles`, `consents` ve `audit_logs` kurallarını yaz.

## İş kuralları

- Yeni hesap yalnızca `client` rolüyle açılır.
- Atanan kişi danışman rolünde olmalıdır.
- Onay ve denetim kayıtları sonradan değiştirilemez.

## Yetkilendirme

- Admin kendi rolünü ve durumunu değiştiremez.
- Admin olmayan biri admin atayamaz.

## Çıktı

- `firestore.rules` (kullanıcı ve rol yönetimi)

## Kontrol

- Danışan başka kullanıcının belgesini okuyamaz (R-03).
