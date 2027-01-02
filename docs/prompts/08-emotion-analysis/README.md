# 08 - Duygu analizi

- **Amaç:** Fotoğraftaki yüzden duyguyu tamamen cihaz üzerinde tahmin etmek ve son kararı kullanıcıya bırakmak.
- **Gereksinimler:** FR-04, FR-05, NFR-01
- **Dokümanlar:** docs/modules/emotion-analysis.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 08.1 | [Yüz ön işleme](1-face-preprocess.md) | `face_preprocessor.dart` |
| 08.2 | [Tahmin servisi](2-inference-service.md) | `emotion_service.dart` |
| 08.3 | [Fotoğraf alma ekranı](3-capture-screen.md) | `camera_analysis_screen.dart` |
| 08.4 | [Sonuç ve düzeltme ekranı](4-result-screen.md) | `analysis_result_screen.dart` |

## Diğer modüllerle ilişki

Seçilen duygu ve tahmin Günlük modülüne aktarılır.

## Testler

T-03, T-04 ve `prepareFace` birim testleri

## Kabul ölçütleri

- Fotoğraf hiçbir sunucuya gönderilmez.
- Kullanıcı onaylamadan duygu kaydı oluşmaz.
