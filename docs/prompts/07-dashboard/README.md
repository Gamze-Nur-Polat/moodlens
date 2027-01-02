# 07 - Ana sayfa ve menü

- **Amaç:** Yetkilere göre değişen alt menüyü, ana sayfayı ve profil ekranını sunmak.
- **Gereksinimler:** FR-03, FR-14, FR-15
- **Dokümanlar:** docs/05-ui-ux-guidelines.md, docs/06-authentication-authorization.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 07.1 | [Yetkiye göre alt menü](1-role-based-menu.md) | `home_shell.dart` |
| 07.2 | [Ana sayfa](2-dashboard.md) | `dashboard_screen.dart` |
| 07.3 | [Profil ve ayarlar](3-profile.md) | `profile_screen.dart` |

## Diğer modüllerle ilişki

Analiz, Günlük, Randevu, Görev ve Bildirim ekranlarına geçiş sağlar.

## Testler

T-12, T-13

## Kabul ölçütleri

- Dört rolün menüsü docs/05 içindeki tabloyla aynıdır.
