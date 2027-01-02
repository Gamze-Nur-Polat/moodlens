# Prompt 03.5: Kural testleri

- **Gereksinim:** NFR-02
- **Girdi:** 00-common-rules; 2, 3 ve 4. adımın çıktısı

## Görev

Kuralların izin ve ret davranışını deneyecek test listesini hazırla.

## Test senaryoları

- R-01: danışman paylaşılmamış günlüğü okuyamaz.
- R-02: admin günlük okuyamaz.
- R-03: danışan başka kullanıcıyı okuyamaz.
- R-04 ve R-05: `daily_stats` danışana kapalı, gözlemciye açık.
- R-06: oturumsuz istek reddedilir.

## İş kuralları

- Yapılmayan test geçti olarak işaretlenmez.

## Çıktı

- `docs/07-test-plan.md` (güvenlik kuralı testleri)

## Kontrol

- Her satırda kimlik, işlem ve beklenen sonuç yazılıdır.
