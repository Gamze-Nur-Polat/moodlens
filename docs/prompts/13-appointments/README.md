# 13 - Randevular

- **Amaç:** Danışanın istediği, danışmanın yönettiği randevu akışını kurmak.
- **Gereksinimler:** FR-12
- **Dokümanlar:** docs/modules/counselor-tracking.md, Randevu durumları

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 13.1 | [Randevu verisi ve durumlar](1-data-status.md) | `care_repository.dart` |
| 13.2 | [Randevu ekranı](2-screen.md) | `appointments_screen.dart` |

## Diğer modüllerle ilişki

Ana sayfadaki sıradaki randevuyu ve bildirimleri besler.

## Testler

T-10

## Kabul ölçütleri

- Danışan isteği `requested`, danışmanın oluşturduğu randevu `planned` başlar.
