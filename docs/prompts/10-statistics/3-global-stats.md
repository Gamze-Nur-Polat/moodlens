# Prompt 10.3: Genel istatistik

- **Gereksinim:** FR-19
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Gözlemci ve admin için anonim toplam ekranını yaz.

## Ekran ve davranış

- Son 30 günün toplamı ve günlük kayıt sayıları.
- Silinen veya düzeltilen kaydın sayaçtan düşülmediği belirtilir.

## Backend iletişimi

- Son 30 gün belge kimliğiyle sorgulanır.

## Yetkilendirme

- Ekran `stats.global.read` ister.

## Çıktı

- `lib/screens/admin/global_stats_screen.dart`

## Kontrol

- Gözlemci yalnızca toplamları görür (T-13).
