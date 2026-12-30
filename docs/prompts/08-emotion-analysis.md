# Prompt 08: Duygu analizi

**Gereksinimler:** FR-04, FR-05, NFR-01
**Girdi dokümanları:** 00-common-rules, modules/emotion-analysis
**İlgili kod:** `emotion_service.dart`, `face_preprocessor.dart`, `screens/analysis/`

## Prompt

### Görev
Fotoğraftaki yüzden duyguyu tamamen cihaz üzerinde tahmin eden servisi ve iki ekranını yaz.

### Veri modeli
- `emotion_analyses`: predictedEmotion, finalEmotion, confidence, scores, modelVersion
- Model girdisi `[1, 48, 48, 1]`, çıktısı 7 olasılık.

### Ekran ve davranış
- Duygu analizi: fotoğraf çek, galeriden seç, kamera kullanmadan seç.
- Analiz sonucu: tahmin, 7 duygu seçeneği, en güçlü 3 olasılık.

### İş kuralları
- Birden fazla yüz varsa en büyüğü seçilir.
- Güven %50 altındaysa öneri yapılmaz, seçim kullanıcıya bırakılır.
- Sonuç kesin dille yazılmaz ve teşhis izlenimi vermez.

### Backend iletişimi
- Görüntü hiçbir sunucuya gönderilmez. Yalnızca sonuç, günlük kaydıyla birlikte yazılır.

### Yetkilendirme
- `moods.write`

### Hata yönetimi ve doğrulama
- Yüz yoksa nasıl düzeltileceği söylenir.
- Kullanıcı kameradan vazgeçerse ekran değişmez.
- Geçici fotoğraf hata olsa bile silinir.

### Diğer modüllerle ilişki
- Seçilen duygu ve tahmin Günlük modülüne aktarılır.

### Test senaryoları
- T-03, T-04
- `prepareFace` için birim testi: normal görüntü ve sınırı aşan yüz kutusu.

## Kabul ölçütleri

- Yüz ön işleme, cihaz gerektirmeyen saf Dart fonksiyonudur.
- Etiket sırası `labels.txt` dosyasından okunur.
