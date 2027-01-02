# Prompt 08.2: Tahmin servisi

- **Gereksinim:** FR-04, NFR-01
- **Girdi:** 00-common-rules; 1. adımın çıktısı, `emotion_model.tflite`, `labels.txt`

## Görev

Yüzü bulup modeli çalıştıran `EmotionService` sınıfını yaz.

## Veri modeli

- Model girdisi `[1, 48, 48, 1]`, çıktısı `[1, 7]`.

## İş kuralları

- Yüzü ML Kit bulur; birden fazla yüz varsa en büyüğü seçilir.
- Etiket sırası `labels.txt` dosyasından okunur.
- Model ilk kullanımda yüklenir ve bellekte tutulur.

## Backend iletişimi

- Ağ çağrısı yapılmaz.

## Hata yönetimi ve doğrulama

- Yüz yoksa nasıl düzeltileceğini anlatan `AppException` fırlatılır.

## Çıktı

- `lib/services/emotion_service.dart`

## Kontrol

- Yüz olmayan fotoğrafta "Yüz bulunamadı" uyarısı çıkar (T-04).
