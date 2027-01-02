# 06 - Rol ve yetki yönetimi

- **Amaç:** Rollerin yetkilerini merkezi olarak tanımlamak, göstermek ve değiştirmek.
- **Gereksinimler:** FR-16
- **Dokümanlar:** docs/06-authentication-authorization.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 06.1 | [Yetki anahtarları](1-permission-keys.md) | `permissions.dart`, `providers.dart` |
| 06.2 | [Roller ekranı](2-roles-screen.md) | `roles_screen.dart`, `admin_repository.dart` |

## Diğer modüllerle ilişki

Menü, ekranlar ve güvenlik kuralları aynı yetki listesini okur.

## Testler

T-12

## Kabul ölçütleri

- Bir yetki kapatılınca ilgili sekme o roldeki kullanıcıda kaybolur.
