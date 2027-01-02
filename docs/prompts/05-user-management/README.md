# 05 - Kullanıcı yönetimi

- **Amaç:** Adminin kullanıcıları arayıp rolünü, durumunu ve danışmanını yönetmesini sağlamak.
- **Gereksinimler:** FR-15, FR-17
- **Dokümanlar:** docs/modules/user-role-management.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 05.1 | [Yönetim işlemleri](1-admin-repository.md) | `admin_repository.dart` |
| 05.2 | [Kullanıcı listesi](2-user-list.md) | `users_screen.dart` |
| 05.3 | [Kullanıcı ayrıntısı](3-user-detail.md) | `user_detail_screen.dart` |
| 05.4 | [İşlem kayıtları](4-audit-log.md) | `audit_log_screen.dart` |

## Diğer modüllerle ilişki

Atama değişince Günlük modülü eski paylaşımları kaldırır.

## Testler

T-11, T-12, R-03

## Kabul ölçütleri

- Rol değişince kullanıcının menüsü yeniden giriş gerekmeden değişir.
- Her yönetim işlemi denetim kaydı bırakır.
