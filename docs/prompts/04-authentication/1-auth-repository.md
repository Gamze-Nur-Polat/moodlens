# Prompt 04.1: Kimlik doğrulama servisi

- **Gereksinim:** FR-01, FR-02
- **Girdi:** 00-common-rules; 02-database-implementation/1

## Görev

Firebase Authentication işlemlerini tek repository içinde topla.

## Veri modeli

- `users`: email, displayName, roleId, isActive, createdAt
- `consents`: accepted, version, acceptedAt

## Backend iletişimi

- İşlemler: kayıt, giriş, çıkış, şifre yenileme, ad değiştirme.
- Kullanıcı ve onay belgesi tek batch ile yazılır.

## Yetkilendirme

- Rol istemciden seçilemez, her zaman `client` yazılır.

## Çıktı

- `lib/repositories/auth_repository.dart`

## Kontrol

- Kayıttan sonra `users` ve `consents` belgeleri aynı uid ile oluşur.
