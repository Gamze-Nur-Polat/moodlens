# Prompt 08.1: Yüz ön işleme

- **Gereksinim:** FR-04
- **Girdi:** 00-common-rules; docs/modules/emotion-analysis.md, Model

## Görev

RGBA görüntüden yüzü kırpıp modelin girdisine dönüştüren saf Dart fonksiyonunu yaz.

## Veri modeli

- Girdi: RGBA pikseller, görüntü boyutu, yüz kutusu.
- Çıktı: 48x48 gri değer, `[0, 1]` aralığında `Float32List`.

## İş kuralları

- Yüz kutusu kareye tamamlanır.
- Gri dönüşüm: 0,299 R + 0,587 G + 0,114 B.
- Her hedef piksel için kaynak alanın ortalaması alınır.

## Hata yönetimi ve doğrulama

- Görüntü sınırını aşan kutuda en yakın kenar pikseli kullanılır.

## Çıktı

- `lib/services/face_preprocessor.dart`

## Kontrol

- İki birim testi: normal görüntü ve sınırı aşan yüz kutusu.
