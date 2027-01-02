# Prompt 05.1: Yönetim işlemleri

- **Gereksinim:** FR-15, FR-17
- **Girdi:** 00-common-rules; 02-database-implementation/1, 03-security-rules/2

## Görev

Rol, hesap durumu ve danışman atama işlemlerini yaz.

## Veri modeli

- `users`, `client_assignments`, `audit_logs` (actorId, action, targetId, createdAt)

## Backend iletişimi

- Her işlem, denetim kaydıyla aynı batch içinde yazılır; biri olmadan diğeri oluşmaz.

## İş kuralları

- Bir danışanın tek danışmanı olur. Danışman seçilmezse atama kaldırılır.
- Hesap silinmez, kapatılır.

## Çıktı

- `lib/repositories/admin_repository.dart`

## Kontrol

- Rol değişikliğinden sonra `audit_logs` içinde eski ve yeni rol görünür.
