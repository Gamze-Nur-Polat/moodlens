# Modül: Duygu Analizi

**Amaç:** Fotoğraftaki yüz ifadesinden duygu önermek. Karşıladığı gereksinimler: FR-04, FR-05, NFR-01.

## Akış

1. Kullanıcı ön kamerayla fotoğraf çeker veya galeriden seçer (en fazla 1024 piksel).
2. ML Kit yüzleri bulur. Birden fazla yüz varsa en büyüğü seçilir.
3. Yüz kare kırpılır, griye çevrilir, 48x48 boyuta indirilir, `[0, 1]` aralığına alınır.
4. Model 7 duygu için olasılık üretir.
5. En yüksek olasılık %50 veya üzerindeyse duygu önerilir, değilse seçim kullanıcıya bırakılır.
6. Fotoğrafın uygulamadaki geçici kopyası silinir.

## Model

| Özellik | Değer |
|---|---|
| Dosya | `assets/models/emotion_model.tflite` (7,3 MB) |
| Mimari | 4 evrişim bloklu CNN |
| Eğitim verisi | FER-2013, 48x48 gri yüz görüntüleri |
| Girdi / çıktı | `[1, 48, 48, 1]` / `[1, 7]` |
| Sınıf sırası | angry, disgust, fear, happy, neutral, sad, surprise |
| Test doğruluğu | %60,6 (7.178 görüntü, dönüştürme öncesi model) |

| Duygu | Precision | Recall | F1 |
|---|---|---|---|
| Öfke | 0,55 | 0,49 | 0,52 |
| Tiksinme | 0,24 | 0,77 | 0,37 |
| Korku | 0,57 | 0,17 | 0,26 |
| Mutluluk | 0,85 | 0,84 | 0,85 |
| Nötr | 0,51 | 0,71 | 0,59 |
| Üzüntü | 0,47 | 0,50 | 0,48 |
| Şaşkınlık | 0,71 | 0,78 | 0,75 |

TFLite sürümü 28 örnek görüntünün tamamında özgün modelle aynı sınıfı seçti. Korku ve tiksinme tahminleri zayıf olduğu için kullanıcı düzeltmesi zorunlu adımdır.

## Veri

`emotion_analyses`: tahmin, son seçim, güven ve olasılıklar. Görüntü kaydedilmez.

## Hatalar

| Durum | Davranış |
|---|---|
| Yüz yok | Nasıl düzelteceğini anlatan mesaj |
| Fotoğraf okunamadı | Tekrar deneme veya elle seçme |
| Kullanıcı vazgeçti | Ekran olduğu gibi kalır |

## Yetki ve ilişkiler

`moods.write` gerekir. Sonuç Günlük modülüne aktarılır. Testler: T-03, T-04 ve `prepareFace` birim testleri.
