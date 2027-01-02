# Prompt 15.1: Birim testleri

- **Gereksinim:** FR-05, FR-07, FR-09, FR-16
- **Girdi:** 00-common-rules; 01-project-setup/3, 02-database-implementation/2, 08-emotion-analysis/1

## Görev

Firebase ve internet gerektirmeyen iş mantığı testlerini yaz.

## Test senaryoları

- Doğrulama, Türkçe arama, gün anahtarı.
- Tahmin eşiği, duygu sayımı, sayaç birleştirme.
- Rol yetkilerinin okunması ve bilinmeyen durum.
- Yüz ön işleme: normal görüntü ve sınırı aşan kutu.

## Çıktı

- `test/logic_test.dart`

## Kontrol

- `flutter test` 8 testi geçer.
