# 04 - Kimlik doğrulama

- **Amaç:** E-posta ve şifreyle kayıt, giriş, çıkış, şifre yenileme ve oturum yönetimini sağlamak.
- **Gereksinimler:** FR-01, FR-02, FR-03
- **Dokümanlar:** docs/06-authentication-authorization.md, docs/modules/user-role-management.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 04.1 | [Kimlik doğrulama servisi](1-auth-repository.md) | `auth_repository.dart` |
| 04.2 | [Giriş ve kayıt ekranları](2-login-register.md) | `login_screen.dart`, `register_screen.dart`, `consent_text.dart` |
| 04.3 | [Oturum kapısı](3-auth-gate.md) | `app.dart`, `complete_profile_screen.dart`, `providers.dart` |

## Diğer modüllerle ilişki

Rol bilgisini Ana sayfa ve menü modülüne aktarır.

## Testler

T-01, T-02, T-11

## Kabul ölçütleri

- Beş oturum durumu ayrı ekrana gider: yükleniyor, kapalı, profil eksik, hesap kapalı, açık.
