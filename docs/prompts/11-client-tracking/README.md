# 11 - Danışan takibi

- **Amaç:** Danışmanın kendi danışanlarını, paylaşılan kayıtları ve seans notlarını izlemesini sağlamak.
- **Gereksinimler:** FR-10, FR-13
- **Dokümanlar:** docs/modules/counselor-tracking.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 11.1 | [Takip verisi](1-data.md) | `care_repository.dart`, `mood_repository.dart` |
| 11.2 | [Danışan listesi](2-client-list.md) | `client_list_screen.dart` |
| 11.3 | [Danışan ayrıntısı ve seans notu](3-client-detail.md) | `client_detail_screen.dart` |
| 11.4 | [Danışman profili](4-counselor-profile.md) | `counselor_profile_screen.dart` |

## Diğer modüllerle ilişki

Günlük görünümünü ve istatistik bileşenini yeniden kullanır.

## Testler

T-07, T-08, R-01

## Kabul ölçütleri

- Danışman, atanmadığı kişiyi hiçbir listede göremez.
