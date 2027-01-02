# 10 - İstatistik ve raporlama

- **Amaç:** Kişisel ve anonim duygu dağılımını göstermek.
- **Gereksinimler:** FR-09, FR-19
- **Dokümanlar:** docs/modules/statistics.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 10.1 | [Anonim günlük sayaç](1-daily-counter.md) | `mood_repository.dart` |
| 10.2 | [Kişisel istatistik](2-personal-stats.md) | `stats_screen.dart`, `common.dart` |
| 10.3 | [Genel istatistik](3-global-stats.md) | `global_stats_screen.dart` |

## Diğer modüllerle ilişki

Günlük modülünün yazdığı veriyi okur.

## Testler

T-13, R-04, R-05 ve sayım birim testi

## Kabul ölçütleri

- Genel ekranda hiçbir kişi bilgisi bulunmaz.
