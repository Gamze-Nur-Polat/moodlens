# Prompt 08.4: Sonuç ve düzeltme ekranı

- **Gereksinim:** FR-05
- **Girdi:** 00-common-rules; 2. ve 3. adımın çıktısı

## Görev

Tahmini gösterip kullanıcıya onaylatan ekranı yaz.

## Ekran ve davranış

- Tahmin, 7 duygu seçeneği, en güçlü 3 olasılık.
- Metin: bu bir tahmindir, teşhis değildir.

## İş kuralları

- Güven %50 altındaysa öneri yapılmaz, seçim kullanıcıya bırakılır.
- Duygu seçilmeden Devam et düğmesi açılmaz.

## Diğer modüllerle ilişki

- Seçilen duygu ve tahmin `JournalEditScreen` ekranına aktarılır.

## Çıktı

- `lib/screens/analysis/analysis_result_screen.dart`

## Kontrol

- Tahmin değiştirilip kaydedilince günlükte seçilen duygu görünür (T-03).
