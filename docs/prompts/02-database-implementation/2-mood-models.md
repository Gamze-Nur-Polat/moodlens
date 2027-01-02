# Prompt 02.2: Duygu ve günlük modelleri

- **Gereksinim:** FR-04 - FR-09, FR-19
- **Girdi:** 00-common-rules; docs/04, duygu koleksiyonları; `labels.txt`

## Görev

Duygu türü, tahmin, duygu kaydı, günlük ve günlük sayaç modellerini yaz.

## Veri modeli

- `EmotionType`, `EmotionPrediction`, `MoodEntry`, `JournalEntry`, `DailyStat`.
- Duygu sırası modelin çıkış sırasıyla aynıdır: angry, disgust, fear, happy, neutral, sad, surprise.

## İş kuralları

- En yüksek olasılık %50 ve üzerindeyse tahmin emin sayılır (`isConfident`).
- `countEmotions` ve `mergeDailyCounts` saf fonksiyondur.

## Çıktı

- `lib/models/mood_models.dart`

## Kontrol

- Eşiğin altındaki tahmin `isConfident == false` döner.
