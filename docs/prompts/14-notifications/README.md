# 14 - Bildirimler

- **Amaç:** Görev ve randevu değişikliklerini karşı tarafa uygulama içinde duyurmak.
- **Gereksinimler:** FR-14
- **Dokümanlar:** docs/modules/notification.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 14.1 | [Bildirim üretme](1-notify-service.md) | `care_repository.dart` |
| 14.2 | [Bildirim listesi ve sayaç](2-list-badge.md) | `notifications_screen.dart`, `dashboard_screen.dart` |

## Diğer modüllerle ilişki

Görev ve Randevu modülleri tarafından üretilir, Ana sayfada sayılır.

## Testler

T-09, T-10

## Kabul ölçütleri

- Okunmamış sayısı canlı güncellenir.
- Bildirim metninde duygu veya günlük içeriği bulunmaz.
