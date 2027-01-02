# Prompt 02.1: Kullanıcı ve yönetim modelleri

- **Gereksinim:** FR-01, FR-15, FR-16, FR-17
- **Girdi:** 00-common-rules; docs/04, kullanıcı ve yetki koleksiyonları

## Görev

Kullanıcı, rol, danışman profili, atama ve denetim kaydı modellerini yaz.

## Veri modeli

- `AppUser`, `AppRole`, `CounselorProfile`, `ClientAssignment`, `AuditLog`.
- Modeller değişmezdir, `fromMap(id, map)` ile oluşturulur.
- `client_assignments` belge kimliği danışanın uid değeridir.

## Hata yönetimi ve doğrulama

- Eksik `isActive` değeri `false` kabul edilir; yanlışlıkla yetki verilmez.

## Çıktı

- `lib/models/user_models.dart`
- `lib/models/parse.dart`

## Kontrol

- Boş `Map` ile oluşturulan kullanıcı pasif sayılır.
